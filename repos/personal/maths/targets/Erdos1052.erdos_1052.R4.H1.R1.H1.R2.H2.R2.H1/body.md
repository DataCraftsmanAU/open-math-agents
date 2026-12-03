Proof of hypothesis H1 of reduction Erdos1052.erdos_1052.R4.H1.R1.H1.R2.H2.R2.

H1 says at most one prime factor of m has its square above m. Two of them, p and q with
p != q, would give p * q | m by coprimality, hence p * q <= m. But the smaller of the two
puts the product strictly above its own square: with p < q, m < p^2 = p * p < p * q, and
symmetrically in the other case. That contradicts p * q <= m.

Verified on the pinned formal-conjectures checkout: kernel accepted, axioms
[propext, Classical.choice, Quot.sound], no sorry.