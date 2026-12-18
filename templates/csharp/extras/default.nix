# Merges every other extras/*.nix into the dev shell's `packages` and `shellHook`.
# Each file is `pkgs: { packages = [ ... ]; shellHook = ""; }`; both keys optional.
# Add one by dropping a file here, or with `ujust create-flake <lang> <extra>`.
pkgs:
let
  files = builtins.filter
    (n: pkgs.lib.hasSuffix ".nix" n && n != "default.nix")
    (builtins.attrNames (builtins.readDir ./.));
  loaded = map (n: import (./. + "/${n}") pkgs) files;
in
{
  packages = builtins.concatMap (e: e.packages or [ ]) loaded;
  shellHook = builtins.concatStringsSep "\n" (map (e: e.shellHook or "") loaded);
}
