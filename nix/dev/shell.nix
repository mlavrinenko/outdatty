# The dev shell. The root flake's `dev` partition loads this module with the
# inputs of nix/dev/flake.nix beside its own, so none of those inputs reach
# the lock of a flake that takes outdatty as an input.
{ inputs, ... }:
{
  perSystem =
    { pkgs, system, ... }:
    {
      # For `nix develop`:
      devShells.default = pkgs.mkShell {
        nativeBuildInputs = [
          inputs.ejectest.packages.${system}.default
          inputs.linecop.packages.${system}.default
        ]
        ++ (with pkgs; [
          rustc
          cargo
          cargo-machete
          cargo-tarpaulin
          clippy
          rustfmt
          just
          worktrunk
          moreutils
          nixd
          rust-analyzer
        ]);
      };
    };
}
