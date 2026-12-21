{
  config,
  pkgs,
  lib,
  ...
}:
let
  cfg = config.virtualisation.vm-isolation-scripts;
in
{
  options.virtualisation.vm-isolation-scripts = {
    enable = lib.mkEnableOption "vm-isolation scripts";

    gpuPciIds = lib.mkOption {
      type = lib.types.listOf lib.types.str;
      description = ''
        PCI addresses of the GPU + its audio function to bind/unbind.
        Example: [ "0000:01:00.0" "0000:01:00.1" ]
      '';
    };

    hostCpus = lib.mkOption {
      type = lib.types.str;
      description = ''
        CPU list the host is pinned to while the VM runs (enable mode).
        Example: "16-31"
      '';
    };

    allCpus = lib.mkOption {
      type = lib.types.str;
      description = ''
        CPU list to restore on disable; should cover all CPUs.
        Example: "0-31"
      '';
    };

    hugepage = {
      size = lib.mkOption {
        type = lib.types.enum [
          "2048kB"
          "1048576kB"
        ];
        default = "2048kB";
        description = ''
          Hugepage size directory under /sys/kernel/mm/hugepages.
          One of: "2048kB" or "1048576kB".
        '';
      };

      count = lib.mkOption {
        type = lib.types.int;
        description = ''
          Number of hugepages to allocate while isolated.
          Example: 2048 (for 2MB pages) or 4 (for 1GB pages).
        '';
      };
    };

    vfioDriver = lib.mkOption {
      type = lib.types.str;
      default = "vfio-pci";
      description = ''
        Driver to bind the GPU to while isolated.
        Example: "vfio-pci"
      '';
    };

    nvidiaModules = lib.mkOption {
      type = lib.types.listOf lib.types.str;
      default = [
        "nvidia"
        "nvidia_modeset"
        "nvidia_uvm"
        "nvidia_drm"
      ];
      description = ''
        NVIDIA kernel modules to unload/load (order matters).
        Example: [ "nvidia" "nvidia_modeset" "nvidia_uvm" "nvidia_drm" ]
      '';
    };

    nvidiaDevGlob = lib.mkOption {
      type = lib.types.str;
      default = "/dev/nvidia*";
      description = ''
        Glob of /dev entries to kill holders of before unloading.
        Example: "/dev/nvidia*"
      '';
    };

    slices = lib.mkOption {
      type = lib.types.listOf lib.types.str;
      default = [
        "system.slice"
        "user.slice"
        "init.scope"
      ];
      description = ''
        systemd slices whose AllowedCPUs get set/restored.
        Example: [ "system.slice" "user.slice" "init.scope" ]
      '';
    };
  };

  config = lib.mkIf cfg.enable (
    let
      gpuIdsShell = lib.concatMapStringsSep " " (x: lib.escapeShellArg x) cfg.gpuPciIds;
      nvidiaModsShell = lib.concatMapStringsSep " " (x: lib.escapeShellArg x) cfg.nvidiaModules;
      slicesShell = lib.concatMapStringsSep " " (x: lib.escapeShellArg x) cfg.slices;

      common = ''
        #!${pkgs.runtimeShell}
        set -euo pipefail

        GPU_IDS=(${gpuIdsShell})
        HOST_CPUS="${cfg.hostCpus}"
        ALL_CPUS="${cfg.allCpus}"
        HP_DIR="/sys/kernel/mm/hugepages/hugepages-${cfg.hugepage.size}"
        HP_COUNT=${toString cfg.hugepage.count}
        VFIO_DRIVER="${cfg.vfioDriver}"
        NVIDIA_MODULES=(${nvidiaModsShell})
        NVIDIA_DEV_GLOB="${cfg.nvidiaDevGlob}"
        SLICES=(${slicesShell})

        DRY_RUN=''${DRY_RUN:-0}
        if [ -t 1 ]; then
          C_RESET=$'\e[0m'; C_DIM=$'\e[2m'; C_BOLD=$'\e[1m'
          C_GREEN=$'\e[32m'; C_RED=$'\e[31m'; C_YELLOW=$'\e[33m'; C_CYAN=$'\e[36m'
        else
          C_RESET=; C_DIM=; C_BOLD=; C_GREEN=; C_RED=; C_YELLOW=; C_CYAN=
        fi

        STEP_N=0
        step() {
          STEP_N=$((STEP_N + 1))
          printf "%s[%02d]%s %s\n" "$C_CYAN" "$STEP_N" "$C_RESET" "$*"
        }
        ok()   { printf "     %s[OK]%s %s\n" "$C_GREEN" "$C_RESET" "$*"; }
        warn() { printf "     %s[WARN]%s %s\n" "$C_YELLOW" "$C_RESET" "$*"; }
        fail() { printf "     %s[FAIL]%s %s\n" "$C_RED" "$C_RESET" "$*" >&2; }
        run() {
          local desc="$1"; shift
          if [ "$DRY_RUN" = "1" ]; then
            printf "     %s(dry-run)%s %s\n" "$C_DIM" "$C_RESET" "$*"
            return 0
          fi
          if "$@"; then
            return 0
          else
            local rc=$?
            fail "command failed (rc=$rc): $*"
            return $rc
          fi
        }

        trap 'rc=$?; [ $rc -ne 0 ] && printf "\n%s[FAIL] aborted (exit %d) at line %d%s\n" "$C_RED" "$rc" "$LINENO" "$C_RESET" >&2; exit $rc' ERR
      '';

      enable-vm-isolation = pkgs.writeShellScriptBin "enable-vm-isolation" ''
        ${common}

        printf '%s==> enable vm-isolation%s\n' "$C_BOLD" "$C_RESET"

        step "Killing processes holding NVIDIA devices (${cfg.nvidiaDevGlob})"
        NVIDIA_DEVS=()
        for d in $NVIDIA_DEV_GLOB; do
          if [ -e "$d" ] && [ ! -d "$d" ]; then
            NVIDIA_DEVS+=("$d")
          fi
        done
        if [ "''${#NVIDIA_DEVS[@]}" -eq 0 ]; then
          warn "no devices match $NVIDIA_DEV_GLOB, skipping"
        elif [ "$DRY_RUN" = "1" ]; then
          printf "     %s(dry-run)%s fuser -k -9 %s\n" "$C_DIM" "$C_RESET" "''${NVIDIA_DEVS[*]}"
        else
          fuser_rc=0
          fuser -k -9 "''${NVIDIA_DEVS[@]}" 2>/dev/null || fuser_rc=$?
          if [ "$fuser_rc" -eq 0 ]; then
            ok "killed processes holding NVIDIA devices"
          elif [ "$fuser_rc" -eq 1 ]; then
            ok "no processes holding NVIDIA devices"
          else
            fail "fuser failed (rc=$fuser_rc)"
            exit "$fuser_rc"
          fi
        fi

        step "Unloading NVIDIA kernel modules (reverse order)"
        for m in $(printf '%s\n' "''${NVIDIA_MODULES[@]}" | tac); do
          if [ "$DRY_RUN" = "1" ]; then
            printf '     %s(dry-run)%s rmmod %s\n' "$C_DIM" "$C_RESET" "$m"
          elif lsmod | awk '{print $1}' | grep -qx "$m"; then
            run "rmmod $m" rmmod "$m" 2>/dev/null || true
            ok "unloaded $m"
          else
            warn "$m not loaded, skipping"
          fi
        done

        step "Unbinding GPU devices from their current drivers"
        for id in "''${GPU_IDS[@]}"; do
          if [ -e "/sys/bus/pci/devices/$id/driver" ]; then
            run "unbind $id" sh -c "echo '$id' > /sys/bus/pci/devices/$id/driver/unbind" || true
            ok "$id unbound"
          else
            warn "$id has no driver, skipping"
          fi
        done

        step "Setting driver_override=$VFIO_DRIVER"
        for id in "''${GPU_IDS[@]}"; do
          run "override $id" sh -c "echo '$VFIO_DRIVER' > /sys/bus/pci/devices/$id/driver_override"
          ok "$id -> $VFIO_DRIVER"
        done

        step "Triggering drivers_probe to hand devices to $VFIO_DRIVER"
        for id in "''${GPU_IDS[@]}"; do
          run "probe $id" sh -c "echo '$id' > /sys/bus/pci/drivers_probe"
          ok "$id probed"
        done

        step "Pinning host CPUs to $HOST_CPUS"
        for s in "''${SLICES[@]}"; do
          run "AllowedCPUs $s" systemctl set-property --runtime "$s" AllowedCPUs="$HOST_CPUS"
          ok "$s -> $HOST_CPUS"
        done

        step "Allocating $HP_COUNT hugepages of ${cfg.hugepage.size}"
        run "hugepages" sh -c "echo '$HP_COUNT' > '$HP_DIR/nr_hugepages'"
        ok "$HP_DIR/nr_hugepages = $HP_COUNT"

        printf '\n%s[OK] enable done%s\n' "$C_GREEN" "$C_RESET"
        printf '  GPU:        %s\n' "''${GPU_IDS[*]}"
        printf '  driver:     %s\n' "$VFIO_DRIVER"
        printf '  host CPUs:  %s\n' "$HOST_CPUS"
        printf '  hugepages:  %s x %s\n' "$HP_COUNT" "${cfg.hugepage.size}"
      '';

      disable-vm-isolation = pkgs.writeShellScriptBin "disable-vm-isolation" ''
        ${common}

        printf '%s==> disable vm-isolation%s\n' "$C_BOLD" "$C_RESET"

        step "Releasing hugepages ($HP_DIR)"
        run "hugepages=0" sh -c "echo 0 > '$HP_DIR/nr_hugepages'"
        ok "released"

        step "Restoring host CPUs to $ALL_CPUS"
        for s in "''${SLICES[@]}"; do
          run "AllowedCPUs $s" systemctl set-property --runtime "$s" AllowedCPUs="$ALL_CPUS"
          ok "$s -> $ALL_CPUS"
        done

        step "Clearing driver_override"
        for id in "''${GPU_IDS[@]}"; do
          run "clear override $id" sh -c "echo > /sys/bus/pci/devices/$id/driver_override"
          ok "$id override cleared"
        done

        step "Unbinding from $VFIO_DRIVER"
        for id in "''${GPU_IDS[@]}"; do
          if [ -e "/sys/bus/pci/devices/$id/driver" ]; then
            run "unbind $id" sh -c "echo '$id' > /sys/bus/pci/devices/$id/driver/unbind" || true
            ok "$id unbound"
          else
            warn "$id has no driver, skipping"
          fi
        done

        step "Reloading NVIDIA kernel modules"
        for m in "''${NVIDIA_MODULES[@]}"; do
          if [ "$DRY_RUN" = "1" ]; then
            printf '     %s(dry-run)%s modprobe %s\n' "$C_DIM" "$C_RESET" "$m"
          else
            run "modprobe $m" modprobe "$m" || true
            ok "loaded $m"
          fi
        done

        step "Triggering drivers_probe to restore native drivers"
        for id in "''${GPU_IDS[@]}"; do
          run "probe $id" sh -c "echo '$id' > /sys/bus/pci/drivers_probe"
          ok "$id probed"
        done

        printf '\n%s[OK] disable done%s\n' "$C_GREEN" "$C_RESET"
        printf '  host CPUs:  %s\n' "$ALL_CPUS"
        printf '  GPU:        %s (returned to native driver)\n' "''${GPU_IDS[*]}"
      '';
    in
    {
      environment.systemPackages = [
        enable-vm-isolation
        disable-vm-isolation
      ];
    }
  );
}
