# SigmaProps

A GAP package: algorithms for σ-properties of finite groups (σ-nilpotent, σ-supersoluble and strongly
σ-supersoluble groups, their hypercentres, least partitions σ). Every algorithm rests on a published proof, cited in
its manual entry.

## Why SigmaProps

The σ-method of A. N. Skiba studies a finite group with respect to a partition σ of the set of all primes: for the
partition into single primes it gives back nilpotent, soluble and supersoluble groups, and for σ = {π, π′} the theory of
π-separable groups, so that many classical results become special cases of one theory. The method grew out of the Gomel
school of finite group theory, whose central subject is classes and formations of finite groups, and is now developed
by several groups in Belarus, China, Spain, Italy and elsewhere.

Most of this theory is structural. Its computational side is young: V. I. Murashka asked which σ-properties of a
permutation group can be checked in polynomial time for a given σ, and for which of them the least suitable partition σ
can be found (Problem 1 in *Computing σ-properties of finite groups in polynomial time*, Comm. Algebra, 2025); further
open problems on σ-properties are listed in A. N. Skiba's survey (Commun. Math. Stat. 4 (2016), §7). SigmaProps
is meant to collect algorithms that answer such questions:

* **recognition** of σ-nilpotent, σ-supersoluble and strongly σ-supersoluble groups for a given σ, by criteria that
  avoid the expensive steps (chief series, centralisers of chief factors) where the theory allows;
* **least partitions** σ for which a group has a given σ-property, and the corresponding tests for all σ at once;
* **subgroups** attached to these classes (σ-nilpotent residual, supersoluble and σ-hypercentres).

Every function rests on a published proof, named in its manual entry, so the package can be used both to compute and
to check examples, test conjectures and reproduce the computations of the papers. Later releases will turn to further
open problems on classes and formations of finite groups posed in the Gomel school. The aim is inclusion in the GAP
distribution.

**Status:** development version 0.1.0-dev: recognition of σ-supersoluble and strongly σ-supersoluble groups, their
least partitions, the supersoluble hypercentre and the σ-nilpotent residual (see the manual). The roadmap and the rules for what may enter are in
[DEVELOPMENT.md](DEVELOPMENT.md).

## Layout

| path | what |
|---|---|
| `PackageInfo.g` | package metadata (GAP reads it to find and load the package) |
| `init.g`, `read.g` | load the declarations (`gap/*.gd`), then the implementations (`gap/*.gi`) |
| `gap/` | the code |
| `doc/` | the manual: `main.xml` (GAPDoc), built by `makedoc.g` |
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
gap -q --packagedirs .. makedoc.g </dev/null
```

## Licence

GNU General Public License, version 2 or (at your option) any later version; see `LICENSE`.
