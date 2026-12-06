# SigmaProps

A GAP package: algorithms for σ-properties of finite groups (σ-nilpotent, σ-supersoluble and strongly
σ-supersoluble groups, their hypercentres, least partitions σ). Every algorithm rests on a published proof, cited in
its manual entry.

**Status:** development version 0.0.1-dev, no algorithms yet. The roadmap and the rules for what may enter are in
[DEVELOPMENT.md](DEVELOPMENT.md).

## Layout

| path | what |
|---|---|
| `PackageInfo.g` | package metadata (GAP reads it to find and load the package) |
| `init.g`, `read.g` | load the declarations (`gap/*.gd`), then the implementations (`gap/*.gi`) |
| `gap/` | the code |
| `doc/` | the manual: `main.xml` (GAPDoc), built by `doc/makedoc.g` |
| `tst/` | tests: `testall.g` runs every `*.tst` file |
| `.github/workflows/CI.yml` | tests and the manual on every push (GitHub Actions) |
| `LICENSE` | GNU GPL version 2 (the package is GPL-2.0-or-later) |
| `CHANGES.md` | release notes |

## Using it from a checkout

```
gap --packagedirs <folder containing SigmaProps>   # or place the folder in ~/.gap/pkg/
gap> LoadPackage("SigmaProps");
```

## Checks before a commit

```
gap -q -c 'if ValidatePackageInfo("PackageInfo.g") then QuitGap(0); fi; QuitGap(1);' </dev/null
gap -q --packagedirs .. tst/testall.g </dev/null
gap -q --packagedirs .. doc/makedoc.g </dev/null
```

## Licence

GNU General Public License, version 2 or (at your option) any later version; see `LICENSE`.
