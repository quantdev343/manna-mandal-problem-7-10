Read("hh.g");
P := SmallGroup(243,27);
Print("P=SmallGroup(243,27): ", StructureDescription(P), " rank(d)=", Rank(P), " class=", NilpotencyClassOfGroup(P), " |Z|=", Size(Centre(P)), "\n");
d := PData(P); Print(d, "\n");
# independent second method: explicit subgroup lattice of cyclic subgroups
cyc := Set(List(AsList(P), x -> Subgroup(P,[x])));;
Print("#cyclic subgroups: ", Length(cyc), "\n");
N3 := Number(cyc, C -> Size(C)=3); Print("N_3(P) via subgroups = ", N3, "\n");
best := [];
for C in cyc do if Size(C) > 1 then
  c := Number(cyc, D -> Size(D) = 3*Size(C) and IsSubgroup(D, C));
  Add(best, [c, Size(C), IsSubgroup(Centre(P),C)]);
fi; od;
Print("multiset of [c_P(C), |C|, C central] with c>=10: ", Collected(Filtered(best, x->x[1]>=10)), "\n");
Print("elements by order: ", Collected(List(AsList(P), Order)), "\n");
Print("Omega_1 = ", StructureDescription(Subgroup(P, Filtered(AsList(P), x->Order(x)<=3))), "\n");
for m in [5,7,11,13,15] do
  Print("m=", m, "  H1: ", N3, "<=", 2*m, " ", N3<=2*m, "   H2 bound for |C|=3: 2*2*m-1=", 4*m-1, "  max c = ", Maximum(List(Filtered(best,x->x[2]=3),x->x[1])), "\n");
od;
# Explicit K = P x C5 : recompute with Sylow subgroup of K to be literal
K := DirectProduct(P, CyclicGroup(5)); S := SylowSubgroup(K,3);
Print("K = P x C5, |K|=", Size(K), ", Sylow3 ~ P: ", IdGroup(S), " m_3=", Size(K)/Size(S), "\n");
# The second smallest example, SmallGroup(243,29), via the fast method:
P29 := SmallGroup(243,29);
Print("P=SmallGroup(243,29): ", PData(P29), "\n");
QUIT;
