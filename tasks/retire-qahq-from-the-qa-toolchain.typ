#import "@local/mindtape:0.4.0": *

#show: task.with(
  title: "Retire qahq from the QA toolchain",
  priority: 5,
  status: proposed(2026, 12, 17),
)

= Problem

`flake.nix` takes `qahq` as an input, so every consumer of outdatty copies the whole qahq bundle, including outdatty itself, and the dev shell gets `ejectest` and `linecop` only through qahq. CI and release do not trust the replacement cache.

= Change

The root flake uses flake-parts with a `dev` partition and keeps only the build inputs. `nix/dev/flake.nix` takes `ejectest` and `linecop` directly from their own flakes, with `inputs.qahq.follows = ""` on ejectest to cut the old bundle, and `nix/dev/shell.nix` loads the dev shell from that partition. `.github/workflows/nix-cache.yml` calls the shared cache workflow in `mlavrinenko/.github` at `v1`, and CI and release trust `mlavrinenko.cachix.org`. `outdatty.yaml` and `outdatty.lock` track the moved dev files and changed workflows.

= Done when

- The root lock no longer contains `qahq`, only `flake-parts`, `naersk` and `nixpkgs`.
- `nix flake check --no-build`, `just fix-check` and `mt check` pass.
