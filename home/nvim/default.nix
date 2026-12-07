{ pkgs, inputs, ... }:

let
  myNeovim = inputs.wrappers.lib.evalPackage (
    { wlib, ... }: {
      imports = [ wlib.wrapperModules.neovim ];

      inherit pkgs;

      specs.general = with pkgs.vimPlugins; [
        catppuccin-nvim
        mini-icons
        oil-nvim
        plenary-nvim
        telescope-nvim
        telescope-fzf-native-nvim
        lualine-nvim
        which-key-nvim
        blink-cmp
        gitsigns-nvim
        nvim-autopairs
        lazydev-nvim
        nvim-lspconfig
        (nvim-treesitter.withPlugins (p: [
          p.lua
          p.nix
          p.bash
          p.yaml
          p.json
          p.markdown
          p.toml
          p.vim
          p.qmljs
          p.html
          p.css
          p.javascript
        ]))
      ];

      runtimePkgs = with pkgs; [
        lua-language-server
        nixd
        nixfmt
        ripgrep
        fd
        gcc
        kdePackages.qtdeclarative
        vscode-langservers-extracted
        typescript-language-server
      ];

      settings.config_directory = ./config;
    }
  );
in
{
  home.packages = [ myNeovim ];

  home.sessionVariables = {
    EDITOR = "nvim";
    VISUAL = "nvim";
  };

  xdg.desktopEntries.nvim = {
    name = "nvim";
    genericName = "Text Editor";
    comment = "Edit text files";
    icon = "nvim";
    exec = "xdg-terminal-exec nvim %F";
    terminal = false;
    categories = [
      "Utility"
      "TextEditor"
      "Development"
    ];
    mimeType = [
      "text/plain"
      "text/markdown"
      "application/json"
      "application/x-shellscript"
    ];
  };
}
