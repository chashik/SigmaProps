# Developing SigmaProps

SigmaProps is a GAP package with algorithms for σ-properties of finite groups. It is developed at Francisk Skorina
Gomel State University as part of a PhD project on algorithmic and structural aspects of the theory of σ-properties
of finite groups.

## What may enter

1. **Only algorithms whose correctness is proved in a paper**: published, accepted, submitted, or a finished
   manuscript of the authors. The manual entry of every function names the paper and the statement (theorem, lemma) it
   rests on; a release (0.1.0, 1.0.0) follows the submission of its paper.
2. **The papers carry no code.** Each paper describes an algorithm briefly through the criterion it rests on; this
   package is where the code is published.
3. **Names** follow the GAP conventions: operations and attributes in CamelCase (`IsSigmaNilpotent`,
   `SupersolubleHypercentre`, …); a partition σ is a list of lists of primes. Before adding a name, check that GAP and
   the distributed packages do not already use it.

## Roadmap: one release per paper

| release | paper | functions (working names) |
|---|---|---|
| 0.1 | A. A. Chagochkin, V. I. Murashka, *Recognising σ-supersoluble permutation groups: a criterion without a chief series and least partitions* (manuscript, to be submitted to Vestsi NAN Belarusi, Physics and Mathematics Series) | strong σ-supersolubility without a chief series; least partitions for both classes; the supersoluble hypercentre; the σ-nilpotent residual |
| 1.0 | a second paper on the two classes of σ-supersoluble groups (in preparation) | one recognition for both classes once they are shown to coincide; tests through Sylow subgroups |

## Tests

- `tst/*.tst` must be fast (minutes in total) and deterministic: small groups with known answers, positive and
  negative cases for every function, and partitions σ with one, two and several blocks.
- Larger checks (many groups, constructed groups, comparison with the definitions) are reported in the papers; the
  package tests cite them.

## Getting into the GAP distribution (facts checked 2026-11-23)

Sources: https://www.gap-system.org/packages/submit/, https://github.com/gap-system/PackageDistro (README),
https://docs.gap-system.org/doc/ref/chap76.html.

- **Submit:** write to the GAP development list (gap@gap-system.org) or open an issue in PackageDistro (template
  "new package"), with the name, a description, the URL of `PackageInfo.g`, the repository URL, and any overlap with
  existing packages.
- **Requirements:** pass `ValidatePackageInfo`; be downloadable (`PackageInfoURL`, `README_URL` and every archive
  reachable; the archive unpacks into one directory without symbolic links); a GPL-2-compatible licence named in
  `License` and included as a file; a manual for all user-facing functions, built and included, with working
  examples; a non-trivial test suite named by `TestFile`; tests pass with all distributed packages loaded and with only
  the needed ones; load without errors or warnings and without changing the behaviour of GAP or other packages.
- **After acceptance** a maintainer adds `packages/SigmaProps/meta.json` to PackageDistro; later releases are picked up
  from `PackageInfoURL`. Every release must increase the version.
- Formal refereeing ("accepted" status) is no longer run (PackageDistro README); the goal is distribution with GAP.

## Before the first public release

- [ ] the authors' full first names; a maintainer with an e-mail; the licence confirmed;
- [ ] paper 1 at least submitted; its algorithms implemented, documented with working examples, tested;
- [ ] `ValidatePackageInfo`, `TestPackage` (with and without `OnlyNeeded`), the manual build, `ShowPackageVariables`
      (no undocumented globals) all clean;
- [ ] GitHub Pages serving `PackageInfo.g` and `README.md`; a release archive at `ArchiveURL`.
