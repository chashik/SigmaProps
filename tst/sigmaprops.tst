# Tests of SigmaProps: worked examples, then every function against an
# implementation from the definitions on all groups of order at most 60.
gap> START_TEST( "sigmaprops.tst" );

# the tests use the Small Groups library, which the package itself does not need
gap> LoadPackage( "smallgrp", false );
true

# Examples (sigma^1 = single primes): S3 yes, A4 no (D = V4 nilpotent, but the
# chain [V4, A4, ...] does not reach 1), S4 no (D = A4 not nilpotent),
# the holomorph of C9 yes (the chain needs two steps).
gap> s1 := G -> List( PrimeDivisors( Size( G ) ), p -> [ p ] );;
gap> IsStronglySigmaSupersoluble( SymmetricGroup( 3 ), [ [ 2 ], [ 3 ] ] );
true
gap> IsStronglySigmaSupersoluble( AlternatingGroup( 4 ), [ [ 2 ], [ 3 ] ] );
false
gap> IsStronglySigmaSupersoluble( SymmetricGroup( 4 ), [ [ 2 ], [ 3 ] ] );
false
gap> H := SmallGroup( 54, 6 );; IsStronglySigmaSupersoluble( H, s1( H ) );
true
gap> Size( SigmaNilpotentResidual( H, s1( H ) ) );
9

# A5 x (C29 : C7) with sigma = {{2,3,5},{7},{29}}: residual C29 (Skiba's example)
gap> G := DirectProduct( AlternatingGroup( 5 ),
>   Image( IsomorphismPermGroup( SmallGroup( 203, 1 ) ) ) );;
gap> Size( SigmaNilpotentResidual( G, [ [ 2, 3, 5 ], [ 7 ], [ 29 ] ] ) );
29
gap> IsSigmaSupersoluble( G, [ [ 2, 3, 5 ], [ 7 ], [ 29 ] ] );
true
gap> IsStronglySigmaSupersoluble( G, [ [ 2, 3, 5 ], [ 7 ], [ 29 ] ] );
true
gap> LeastSigmaSupersolublePartition( G );
[ [ 2, 3, 5 ], [ 7 ], [ 29 ] ]
gap> LeastStronglySigmaSupersolublePartition( G );
[ [ 2, 3, 5 ], [ 7 ], [ 29 ] ]
gap> Size( SupersolubleHypercentre( G ) );
203

# Input checks
gap> IsSigmaSupersoluble( SymmetricGroup( 3 ), [ [ 2 ] ] );
Error, <sigma> must cover the prime divisors of |<G>|
gap> IsSigmaSupersoluble( SymmetricGroup( 3 ), [ [ 2, 3 ], [ 3 ] ] );
Error, the classes of <sigma> must be pairwise disjoint

# Implementations from the definitions
gap> NilQuot := function( G, N, S ) local h, Q;
>   h := NaturalHomomorphismByNormalSubgroupNC( G, N ); Q := Image( h );
>   return ForAll( S, b -> IsSubset( b, PrimeDivisors( Size( NormalClosure( Q,
>     SubgroupNC( Q, Concatenation( List( Filtered( PrimeDivisors( Size( Q ) ),
>       p -> p in b ), p -> GeneratorsOfGroup( SylowSubgroup( Q, p ) ) ) ) ) ) ) ) ) );
> end;;
gap> RefRes := { G, S } -> Intersection( Filtered( NormalSubgroups( G ),
>   N -> NilQuot( G, N, S ) ) );;
gap> ChiefFactorsThrough := function( G, N ) local cs; cs := ChiefSeriesThrough( G, [ N ] );
>   return List( [ 1 .. Length( cs ) - 1 ], i -> [ cs[ i ], cs[ i + 1 ] ] ); end;;
gap> PiG := function( G, f ) local h; h := NaturalHomomorphismByNormalSubgroupNC( G, f[2] );
>   return Union( PrimeDivisors( Size( f[1] ) / Size( f[2] ) ), PrimeDivisors( Index( G,
>     PreImage( h, Centralizer( Image( h ), Image( h, f[1] ) ) ) ) ) ); end;;
gap> InOne := { S, T } -> ForAny( S, b -> IsSubset( b, T ) );;
gap> RefWide := { G, S } -> ForAll( ChiefFactorsThrough( G, TrivialSubgroup( G ) ),
>   f -> IsPrimeInt( Size( f[1] ) / Size( f[2] ) ) or InOne( S, PiG( G, f ) ) );;
gap> RefStrong := function( G, S ) local D; D := RefRes( G, S );
>   return ForAll( Filtered( ChiefFactorsThrough( G, D ), f -> IsSubgroup( D, f[1] ) ),
>     f -> IsPrimeInt( Size( f[1] ) / Size( f[2] ) ) ); end;;
gap> RefZU := G -> Maximum( List( Filtered( NormalSubgroups( G ), N -> ForAll(
>   Filtered( ChiefFactorsThrough( G, N ), f -> IsSubgroup( N, f[1] ) ),
>   f -> IsPrimeInt( Size( f[1] ) / Size( f[2] ) ) ) ), Size ) );;
gap> Finer := { T, S } -> ForAll( T, b -> InOne( S, b ) );;
gap> bad := 0;; groups := 0;; pairs := 0;;
gap> for n in [ 2 .. 60 ] do for k in [ 1 .. NumberSmallGroups( n ) ] do
>   G := Image( IsomorphismPermGroup( SmallGroup( n, k ) ) ); groups := groups + 1;
>   if Size( SupersolubleHypercentre( G ) ) <> RefZU( G ) then bad := bad + 1; fi;
>   for S in PartitionsSet( PrimeDivisors( n ) ) do pairs := pairs + 1;
>     if SigmaNilpotentResidual( G, S ) <> RefRes( G, S ) then bad := bad + 1; fi;
>     if IsSigmaSupersoluble( G, S ) <> RefWide( G, S ) then bad := bad + 1; fi;
>     if IsStronglySigmaSupersoluble( G, S ) <> RefStrong( G, S ) then bad := bad + 1; fi;
>     if Finer( LeastSigmaSupersolublePartition( G ), S ) <> RefWide( G, S ) then bad := bad + 1; fi;
>     if Finer( LeastStronglySigmaSupersolublePartition( G ), S ) <> RefStrong( G, S ) then
>       bad := bad + 1; fi;
>   od; od; od;
gap> [ groups, pairs, bad ];
[ 311, 591, 0 ]
gap> STOP_TEST( "sigmaprops.tst" );
