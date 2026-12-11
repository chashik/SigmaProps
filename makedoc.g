#############################################################################
##
##  makedoc.g: builds the manual in doc/ with GAPDoc. Run from the package
##  directory:  gap -q makedoc.g </dev/null
##
LoadPackage( "GAPDoc" );
dir := DirectoriesPackageLibrary( "Sigmatica", "doc" )[1];
MakeGAPDocDoc( dir, "main", [ ], "Sigmatica", "MathJax" );
CopyHTMLStyleFiles( dir );
GAPDocManualLab( "Sigmatica" );
QUIT;
