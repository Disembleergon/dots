{ pkgs, ... }:
{
  programs.helix = {
    enable = true;
    settings = {
      theme = "gruvbox-material";
      editor.cursor-shape = {
        normal = "block";
        insert = "bar";
        select = "underline";
      };
    };

    languages.language = [
      {
        name = "nix";
        auto-format = true;
        formatter.command = "nixfmt -";
      }
      {
        name = "rust";
        auto-format = true;
      }
    ];

    extraPackages = with pkgs; [
      nixd
      nixfmt
      rust-analyzer
    ];
  };

}
