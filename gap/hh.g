# Literal implementation of Manna-Mandal (H1),(H2) for a p-group P.
#  c_P(C) = # cyclic D <= P containing C as a maximal subgroup (C cyclic, C<>1)
#  N_p(P) = c_P(1) = # subgroups of order p
# A cyclic p-group D has a unique maximal subgroup <d^p>, so D contains C as a maximal
# subgroup iff <d^p> = C. Hence c_P(C) = #{y : <y^p> = C} / phi(p|C|).
cyckey := function(g) local o; o := Order(g);
  return Minimum(List(Filtered([1..o], k -> Gcd(k,o)=1), k -> g^k)); end;
PData := function(P)
  local p, els, N, cnt, y, z, k, maxr, worst, key, ok, c, phiC, r;
  p := PrimePGroup(P); els := AsList(P);
  N := Number(els, x -> Order(x) = p) / (p-1);
  cnt := NewDictionary(One(P), true);   # key(C) -> number of y with <y^p>=C
  for y in els do
    z := y^p;
    if z <> One(P) then
      key := cyckey(z);
      r := LookupDictionary(cnt, key);
      if r = fail then AddDictionary(cnt, key, 1); else AddDictionary(cnt, key, r+1); fi;
    fi;
  od;
  # every cyclic C<>1 appears with c>=0; those with no covers have c=0 (irrelevant for H2)
  maxr := 0; worst := fail;
  for y in els do
    if y <> One(P) and cyckey(y) = y then
      r := LookupDictionary(cnt, y); if r = fail then r := 0; fi;
      phiC := Phi(Order(y));
      c := r / (p*phiC);           # phi(p|C|) = p*phi(|C|)
      if not IsInt(c) then Error("non-integer c"); fi;
      # H2 fails for m iff c > 2*phiC*m - 1  iff m < (c+1)/(2 phiC)
      if (c+1)/(2*phiC) > maxr then maxr := (c+1)/(2*phiC); worst := [Order(y), c, y in Centre(P)]; fi;
    fi;
  od;
  return rec(p:=p, N:=N, R:=maxr, worst:=worst);
end;
# smallest admissible m (odd, coprime to p, >=1) with H1: N <= 2m
MinM := function(p, N) local m; m := 1;
  while not (2*m >= N and IsOddInt(m) and Gcd(m,p)=1) do m := m+1; od; return m; end;
