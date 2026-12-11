# The package loads and reports its version. Real tests come with the algorithms.
gap> START_TEST( "loading.tst" );
gap> IsString( PackageInfo( "Sigmatica" )[1].Version );
true
gap> STOP_TEST( "loading.tst" );
