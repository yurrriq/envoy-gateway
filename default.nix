{
  pkgs,
  name,
  version,
  ...
}:

pkgs.buildGoApplication {
  pname = name;
  version = version;

  src = builtins.path {
    name = "source";
    path = ./.;
  };

  modules = ./gomod2nix.toml;
}
