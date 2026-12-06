#############################################################################
##
##  makedoc.g: builds the manual with GAPDoc (run from the package directory:
##  gap -q makedoc.g </dev/null   or   gap -q doc/makedoc.g from the root)
##
LoadPackage( "GAPDoc" );
dir := DirectoriesPackageLibrary( "SigmaProps", "doc" )[1];
MakeGAPDocDoc( dir, "main", [ ], "SigmaProps", "MathJax" );
CopyHTMLStyleFiles( dir );
GAPDocManualLab( "SigmaProps" );
QUIT;
