#############################################################################
##
##  SigmaProps.gi: implementations
##
##  [CM] A. A. Chagochkin, V. I. Murashka, Recognising sigma-supersoluble
##       permutation groups: a criterion without a chief series and least
##       partitions (manuscript, 2026).
##  [Mu] V. I. Murashka, Computing sigma-properties of finite groups in
##       polynomial time, Comm. Algebra 53 (2025).
##

#############################################################################
##  helpers (not exported)
##

# check sigma and return its trace on pi(G): the nonempty sets b cap pi(G)
BindGlobal( "SIGMAPROPS_Trace", function( G, sigma )
  local primes, all;
  if not IsList( sigma ) or ForAny( sigma, b -> not IsList( b ) ) then
    Error( "<sigma> must be a list of lists of primes" );
  fi;
  all := Concatenation( sigma );
  if not ForAll( all, IsPrimeInt ) then
    Error( "the classes of <sigma> must consist of primes" );
  fi;
  if Length( Set( all ) ) <> Length( all ) then
    Error( "the classes of <sigma> must be pairwise disjoint" );
  fi;
  primes := PrimeDivisors( Size( G ) );
  if not IsSubset( Set( all ), primes ) then
    Error( "<sigma> must cover the prime divisors of |<G>|" );
  fi;
  return Filtered( List( sigma, b -> Intersection( Set( b ), primes ) ),
                   b -> b <> [ ] );
end );

# a set of primes lies in one class of the partition
BindGlobal( "SIGMAPROPS_InOneClass", function( partition, primes )
  return primes = [ ] or ForAny( partition, b -> IsSubset( b, primes ) );
end );

# tau <= rho: every class of tau lies in a class of rho
BindGlobal( "SIGMAPROPS_IsFiner", function( tau, rho )
  return ForAll( tau, b -> SIGMAPROPS_InOneClass( rho, b ) );
end );

# the connected components of the hypergraph on <primes> with edges <sets>
BindGlobal( "SIGMAPROPS_Components", function( primes, sets )
  local blocks, s, hit;
  blocks := List( primes, p -> [ p ] );
  for s in sets do
    hit := Filtered( blocks, b -> Intersection( b, s ) <> [ ] );
    blocks := Concatenation( Filtered( blocks, b -> Intersection( b, s ) = [ ] ),
                             [ Union( Concatenation( hit, [ s ] ) ) ] );
  od;
  return Set( blocks, Set );
end );

# the b-part of an element g (b a set of primes): the power of g whose order
# is the b-part of the order of g
BindGlobal( "SIGMAPROPS_PartOfElement", function( g, b )
  local n, a;
  n := Order( g );
  a := Product( Filtered( PrimeDivisors( n ), p -> p in b ),
                p -> p ^ PValuation( n, p ), 1 );
  if a = n then return g; fi;
  return g ^ ChineseRem( [ a, n / a ], [ 1, 0 ] );
end );

# O^pi(X): the normal closure of the Sylow q-subgroups of X, q not in pi
BindGlobal( "SIGMAPROPS_OUpper", function( X, pi )
  local gens;
  gens := Concatenation( List( Filtered( PrimeDivisors( Size( X ) ),
                                         q -> not q in pi ),
                               q -> GeneratorsOfGroup( SylowSubgroup( X, q ) ) ) );
  if gens = [ ] then return TrivialSubgroup( X ); fi;
  return NormalClosure( X, SubgroupNC( X, gens ) );
end );

# G'G^(p-1)
BindGlobal( "SIGMAPROPS_DerivedTimesPowers", function( G, p )
  return ClosureGroup( DerivedSubgroup( G ),
                       List( GeneratorsOfGroup( G ), g -> g ^ ( p - 1 ) ) );
end );

# [P, A, ..., A] = 1 for subgroups P, A normal in G
BindGlobal( "SIGMAPROPS_ActsNilpotently", function( P, A )
  local X, Y;
  X := P;
  while not IsTrivial( X ) do
    Y := CommutatorSubgroup( X, A );
    if Size( Y ) = Size( X ) then return false; fi;
    X := Y;
  od;
  return true;
end );

# the least partition of pi(G/K) for which G/K is sigma-nilpotent [Mu, Thm 3(1)]:
# classes are merged while the parts of the generators show that the quotient
# is not nilpotent for the current partition
BindGlobal( "SIGMAPROPS_LeastNilpotentPartitionMod", function( G, K )
  local primes, blocks, gens, parts, pis, n, i, j, edges, H;
  primes := PrimeDivisors( Size( G ) / Size( K ) );
  blocks := List( primes, p -> [ p ] );
  gens := Filtered( GeneratorsOfGroup( G ), g -> not g in K );
  repeat
    n := Length( blocks );
    parts := List( blocks, b -> Filtered( List( gens,
                     g -> SIGMAPROPS_PartOfElement( g, b ) ), x -> not x in K ) );
    pis := List( parts, function( P )
      if P = [ ] then return [ ]; fi;
      H := SubgroupNC( G, P );
      return PrimeDivisors( Size( H ) / Size( Intersection( H, K ) ) );
    end );
    edges := [ ];
    for i in [ 1 .. n ] do
      for j in [ i + 1 .. n ] do
        if Intersection( pis[ i ], blocks[ j ] ) <> [ ]
           or Intersection( pis[ j ], blocks[ i ] ) <> [ ]
           or ForAny( parts[ i ], x -> ForAny( parts[ j ],
                                               y -> not Comm( x, y ) in K ) ) then
          Add( edges, Union( blocks[ i ], blocks[ j ] ) );
        fi;
      od;
    od;
    blocks := SIGMAPROPS_Components( primes, Concatenation( blocks, edges ) );
  until Length( blocks ) = n;
  return blocks;
end );

#############################################################################
##  the sigma-nilpotent residual [Mu, Algorithm 2]: the normal closure of the
##  subgroups O^{sigma_i} of the groups generated by the sigma_i-parts of the
##  generators and of the commutators of parts from different classes
##
InstallGlobalFunction( SigmaNilpotentResidual, function( G, sigma )
  local blocks, gens, parts, T, i, j, x, y;
  blocks := SIGMAPROPS_Trace( G, sigma );
  if Size( G ) = 1 then return G; fi;
  gens := Filtered( GeneratorsOfGroup( G ), g -> not IsOne( g ) );
  parts := List( blocks, b -> Filtered( List( gens,
                   g -> SIGMAPROPS_PartOfElement( g, b ) ), x -> not IsOne( x ) ) );
  T := [ ];
  for i in [ 1 .. Length( blocks ) ] do
    Append( T, GeneratorsOfGroup( SIGMAPROPS_OUpper( SubgroupNC( G, parts[ i ] ),
                                                     blocks[ i ] ) ) );
    for j in [ i + 1 .. Length( blocks ) ] do
      for x in parts[ i ] do
        for y in parts[ j ] do
          Add( T, Comm( x, y ) );
        od;
      od;
    od;
  od;
  T := Filtered( T, x -> not IsOne( x ) );
  if T = [ ] then return TrivialSubgroup( G ); fi;
  return NormalClosure( G, SubgroupNC( G, T ) );
end );

#############################################################################
##  Z_U(G) layer by layer: each layer is the product of the minimal normal
##  subgroups of prime order of the quotient by the previous one; for a prime p
##  they generate C_V(K), V = Omega_1(Z(O_p(Q))), K = Q'Q^{p-1}
##
InstallMethod( SupersolubleHypercentre, "layer by layer", [ IsGroup ],
function( G )
  local Z, hom, Q, gens, p, P, V, grow;
  Z := TrivialSubgroup( G );
  repeat
    hom := NaturalHomomorphismByNormalSubgroupNC( G, Z );
    Q := Image( hom );
    gens := [ ];
    for p in PrimeDivisors( Size( Q ) ) do
      P := PCore( Q, p );
      if Size( P ) > 1 then
        V := Omega( Centre( P ), p, 1 );
        Append( gens, Filtered( GeneratorsOfGroup(
                  Centralizer( V, SIGMAPROPS_DerivedTimesPowers( Q, p ) ) ),
                  x -> not IsOne( x ) ) );
      fi;
    od;
    grow := gens <> [ ];
    if grow then
      Z := PreImage( hom, NormalClosure( Q, SubgroupNC( Q, gens ) ) );
    fi;
  until not grow;
  return Z;
end );

#############################################################################
##  Algorithm 1 of [CM] (Theorem 2, condition (4)): G is strongly
##  sigma-supersoluble iff D = G^{N_sigma} is nilpotent and G'G^{p-1} acts
##  nilpotently on O_p(D) for every prime p
##
InstallGlobalFunction( IsStronglySigmaSupersoluble, function( G, sigma )
  local D, p;
  D := SigmaNilpotentResidual( G, sigma );
  if IsTrivial( D ) then return true; fi;
  if not IsNilpotentGroup( D ) then return false; fi;
  for p in PrimeDivisors( Size( D ) ) do
    if not SIGMAPROPS_ActsNilpotently( SylowSubgroup( D, p ),
             SIGMAPROPS_DerivedTimesPowers( G, p ) ) then
      return false;
    fi;
  od;
  return true;
end );

#############################################################################
##  Algorithm 3 of [CM] (Theorem 3): the components of the hypergraph on pi(G)
##  whose edges are pi(F) cup pi(G/C_G(F)) for the noncyclic chief factors F
##
InstallMethod( LeastSigmaSupersolublePartition, "chief factors", [ IsGroup ],
function( G )
  local cs, sets, i, A, B, hom, C;
  sets := [ ];
  if Size( G ) > 1 then
    cs := ChiefSeries( G );
    for i in [ 1 .. Length( cs ) - 1 ] do
      A := cs[ i ]; B := cs[ i + 1 ];
      if not IsPrimeInt( Size( A ) / Size( B ) ) then
        hom := NaturalHomomorphismByNormalSubgroupNC( G, B );
        C := PreImage( hom, Centralizer( Image( hom ), Image( hom, A ) ) );
        Add( sets, Union( PrimeDivisors( Size( A ) / Size( B ) ),
                          PrimeDivisors( Index( G, C ) ) ) );
      fi;
    od;
  fi;
  return SIGMAPROPS_Components( PrimeDivisors( Size( G ) ), sets );
end );

#############################################################################
##  Algorithm 4 of [CM] (Theorem 4): the least partition of pi(G/Z_U(G)) for
##  which G/Z_U(G) is sigma-nilpotent [Mu, Theorem 3(1)], with the primes of
##  Z_U(G) that do not divide |G/Z_U(G)| as one-element classes
##
InstallMethod( LeastStronglySigmaSupersolublePartition, "via Z_U(G)", [ IsGroup ],
function( G )
  local Z, least, rest;
  Z := SupersolubleHypercentre( G );
  least := SIGMAPROPS_LeastNilpotentPartitionMod( G, Z );
  rest := Difference( PrimeDivisors( Size( G ) ), PrimeDivisors( Index( G, Z ) ) );
  return Set( Concatenation( least, List( rest, p -> [ p ] ) ), Set );
end );

#############################################################################
##  sigma-supersolubility by Theorem 3, condition (3) of [CM]
##
InstallGlobalFunction( IsSigmaSupersoluble, function( G, sigma )
  return SIGMAPROPS_IsFiner( LeastSigmaSupersolublePartition( G ),
                             SIGMAPROPS_Trace( G, sigma ) );
end );
