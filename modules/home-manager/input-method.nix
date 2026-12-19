{ ... }:
{
  xdg.dataFile."fcitx5/rime/default.custom.yaml".text = ''
    patch:
      schema_list:
        - schema: rime_ice
        - schema: double_pinyin_flypy
      menu/page_size: 9
  '';
  xdg.dataFile."fcitx5/rime/double_pinyin_flypy.custom.yaml".text = ''
    patch:
      translator/preedit_format: []
  '';
}
