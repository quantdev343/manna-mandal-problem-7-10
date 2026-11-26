Read("hh.g");
# For each p-group P: N, R=max_C (c+1)/(2phi|C|). A violation (H1 true, H2 false) exists for K=P x C_m
# iff some admissible m (odd, coprime to p) has N<=2m and m<R; monotone in m, so test m0=MinM(p,N).
for q in [[3,3],[3,4],[3,5],[3,6],[5,3],[5,4],[7,3],[7,4],[11,3],[13,3],[5,5]] do
  p := q[1]; n := q[2]; nv := 0; ab := 0; abbad := 0; viol := [];
  for i in [1..NrSmallGroups(p^n)] do
    P := SmallGroup(p^n, i); d := PData(P);
    m0 := MinM(p, d.N);
    if IsAbelian(P) then
      ab := ab+1;
      # abelian sanity: c_P(C) <= p^(r-1) and Cor 7.8(iii): H1 => H2
      r := Length(AbelianInvariants(P));
      if m0 < d.R or d.N <> (p^r-1)/(p-1) then abbad := abbad+1; fi;
    fi;
    if m0 < d.R then nv := nv+1; Add(viol, [i, d.N, m0, d.R, d.worst, p^n*m0]); fi;
  od;
  Print("order ", p, "^", n, ": groups=", NrSmallGroups(p^n), " abelian=", ab, " abelian anomalies=", abbad,
        " violating=", nv, "\n");
  for v in viol do Print("   #", v[1], " N=", v[2], " m_min=", v[3], " R=", v[4], " worst[|C|,c,central]=", v[5], " |K|=", v[6], "\n"); od;
od;
QUIT;
