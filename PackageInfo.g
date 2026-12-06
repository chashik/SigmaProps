#############################################################################
##
##  PackageInfo.g for the package `SigmaProps'
##
##  Placeholders to fill before the first release:
##  the authors' full first names, and a maintainer with an e-mail
##  (GAP requires an e-mail, web page or postal address for every maintainer).
##
SetPackageInfo( rec(

PackageName := "SigmaProps",
Subtitle := "Algorithms for sigma-properties of finite groups",
Version := "0.0.1-dev",
Date := "23/11/2026", # dd/mm/yyyy format
License := "GPL-2.0-or-later",

Persons := [
  rec(
    LastName      := "Chagochkin",
    FirstNames    := "A. A.",
    IsAuthor      := true,
    IsMaintainer  := false,
    Place         := "Gomel",
    Institution   := "Francisk Skorina Gomel State University",
  ),
],

SourceRepository := rec(
    Type := "git",
    URL := "https://github.com/chashik/SigmaProps",
),
IssueTrackerURL := Concatenation( ~.SourceRepository.URL, "/issues" ),
PackageWWWHome  := "https://chashik.github.io/SigmaProps/",
PackageInfoURL  := Concatenation( ~.PackageWWWHome, "PackageInfo.g" ),
README_URL      := Concatenation( ~.PackageWWWHome, "README.md" ),
ArchiveURL      := Concatenation( ~.SourceRepository.URL,
                                 "/releases/download/v", ~.Version,
                                 "/", ~.PackageName, "-", ~.Version ),

ArchiveFormats := ".tar.gz",

AbstractHTML :=
  "The <span class=\"pkgname\">SigmaProps</span> package provides algorithms \
for sigma-properties of finite groups (sigma-nilpotent, sigma-supersoluble and \
strongly sigma-supersoluble groups, hypercentres and least partitions), each \
resting on a published proof.",

PackageDoc := rec(
  BookName  := "SigmaProps",
  ArchiveURLSubset := ["doc"],
  HTMLStart := "doc/chap0_mj.html",
  PDFFile   := "doc/manual.pdf",
  SixFile   := "doc/manual.six",
  LongTitle := "Algorithms for sigma-properties of finite groups",
),

Dependencies := rec(
  GAP := ">= 4.12",
  NeededOtherPackages := [ [ "GAPDoc", ">= 1.6" ] ],
  SuggestedOtherPackages := [ ],
  ExternalConditions := [ ],
),

AvailabilityTest := ReturnTrue,

TestFile := "tst/testall.g",

Keywords := [ "sigma-property", "sigma-nilpotent", "sigma-supersoluble",
              "hypercentre", "formation", "permutation group algorithm" ],

));
