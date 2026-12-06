#############################################################################
##
##  testall.g: runs every test file in tst/
##
LoadPackage( "SigmaProps" );
TestDirectory( DirectoriesPackageLibrary( "SigmaProps", "tst" ),
  rec( exitGAP := true ) );
FORCE_QUIT_GAP( 1 ); # if we ever get here, there was an error
