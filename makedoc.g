#############################################################################
##
##  makedoc.g: builds the manual in doc/ with GAPDoc. Run from the package
##  directory:  gap -q makedoc.g </dev/null
##
LoadPackage( "GAPDoc" );
dir := DirectoriesPackageLibrary( "SigmaProps", "doc" )[1];
MakeGAPDocDoc( dir, "main", [ ], "SigmaProps", "MathJax" );
CopyHTMLStyleFiles( dir );
GAPDocManualLab( "SigmaProps" );
QUIT;
