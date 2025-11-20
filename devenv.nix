{
  pkgs,
  inputs,
  ...
}:

{
  env.FONTCONFIG_FILE = pkgs.makeFontsConf {
    fontDirectories = [
      pkgs.nerd-fonts.iosevka
    ];
  };

  git-hooks.hooks = {
    deadnix.enable = true;
    gofmt.enable = true;
    nixfmt.enable = true;
  };

  languages.go = {
    enable = true;
    # package = pkgs.go_1_25;
  };

  outputs =
    let
      name = "envoy-gateway";
      version = "1.6.1";
    in
    {
      app = import ./default.nix { inherit pkgs name version; };
    };

  overlays = [
    inputs.emacs-overlay.overlay
    # (_final: _prev: {
    #   go_1_25 =
    #     (import inputs.nixpkgs-923e15d2 {
    #       inherit (pkgs.stdenv) system;
    #     }).go;
    # })
  ];

  packages = with pkgs; [
    (emacsWithPackagesFromUsePackage {
      alwaysEnsure = true;
      config = ./emacs.el;
    })
  ];
}
