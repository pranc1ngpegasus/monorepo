{ lib }:
let
  cargoSources =
    path:
    lib.fileset.unions [
      ((import ./cargoTomlAndLock.nix { inherit lib; }) path)
      ((import ./configToml.nix { inherit lib; }) path)
      ((import ./rust.nix { inherit lib; }) path)
    ];
in
{
  inherit cargoSources;

  cargoDenySources =
    path:
    lib.fileset.unions [
      (cargoSources path)
      ((import ./cargoDeny.nix { inherit lib; }) path)
    ];
}
