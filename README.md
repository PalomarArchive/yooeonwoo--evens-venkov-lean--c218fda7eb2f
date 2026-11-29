# The Evens–Venkov Theorem (Finite Generation of Group Cohomology) in Lean 4

A complete, sorry-free, universe-polymorphic Lean 4 (`v4.35.0-rc2` / Mathlib `v4.35.0-rc2`) formalization of the **Evens–Venkov Theorem** (Venkov 1959; Golod 1959; Evens 1961):

> **Theorem (`HopfAlgebraCohomology.cohomologyRing_finiteType_monoidAlgebra`).**
> For every field $k$ and every finite group $G$ (in any universe `u`), the group cohomology ring
> $$H^*(G, k) = \operatorname{Ext}^*_{k[G]}(k, k) = \bigoplus_{n \ge 0} \operatorname{Ext}^n_{k[G]}(k, k)$$
> (equipped with the Yoneda product) is a finitely generated $k$-algebra (`Algebra.FiniteType k (Bialgebra.cohomologyRing k (MonoidAlgebra k G))`).

## Exact Upstream Correspondence

`Challenge.lean` reproduces `GradedMonoid.mk_eq_mk`, the Yoneda graded-algebra instances (`CategoryTheory.Abelian.Ext.instGRing`, `instGAlgebra`, `instGmodule`), `Bialgebra.trivialModuleCat`, `Bialgebra.cohomologyRing`, and `HopfAlgebraCohomology.cohomologyRing_finiteType_monoidAlgebra` verbatim in namespace, universe polymorphism, and type from [`google-deepmind/formal-conjectures`](https://github.com/google-deepmind/formal-conjectures/blob/f606af160664c5a10952e9a957b100a1cd45bbeb/FormalConjectures/Arxiv/math.0301027/FiniteGenerationOfCohomology.lean).

## Proof Architecture (`EvensVenkov/Proof.lean`, 6,620 lines)

The proof follows Evens's (1961) purely algebraic induction via the Evens norm map, without assuming $\operatorname{char}(k) = p$ or algebraically closed $k$:

1. **Base Cases & Reduction to Finite $p$-Groups:** Handles invertible group orders ($H^{>0}(G, k) = 0$) and all finite cyclic groups directly. Shows that the Shapiro isomorphism respects the coefficient action and that restriction to a Sylow $p$-subgroup is injective on $H^*(G, k)$, reducing finite generation over $k$ to finite $p$-groups (via integrality of $H^*(G, k)$ over the subalgebra of even-degree classes and restriction).
2. **Normal Prime-Index Induction:** For a normal subgroup $H \trianglelefteq G$ of prime index, constructs the two connecting maps of the inflated cyclic resolution to reduce finite generation of $H^*(G, k)$ to Noetherianity over the even subalgebra of $H^*(H, k)$ together with a monic fixed-coset polynomial factorization.
3. **Chain-Level Comparison & Koszul Graded-Commutativity (`groupEvenCentral`):** Packages the standard bar resolution as a $\mathbb{Z}/2$-graded module with an explicit contracting homotopy, proves the comparison theorem, and carries out the Eckmann–Hilton argument at the chain level on the twofold tensor product with Koszul signs to prove centrality of all even-degree cohomology classes in $H^*(G, k)$.
4. **The Evens Norm Polynomial (`fixedCosetFactors`):** Constructs the signed tensor power of the standard resolution indexed by the cosets $G / H$, builds the Evens norm cocycle of any even-degree homogeneous class $b \in H^{2m}(H, k)$, and proves the restriction identity $\operatorname{res}(c_{r+1}) = q_{r+1} + b \cdot q_r$, yielding a monic polynomial $F \in H^{\text{even}}(G, k)[X]$ whose restriction to $H$ is divisible by $X + b$.

## Verification

- **Lean toolchain:** `leanprover/lean4:v4.35.0-rc2` / Mathlib `v4.35.0-rc2`
- **Axioms:** Standard Lean axioms only (`[propext, Classical.choice, Quot.sound]`); zero `sorry`, zero `native_decide`
- **Independent checks:** `lake build`, `leanchecker`, `scripts/check-lean-sources.py`, `scripts/validate-formalization.rb`, and Palomar Comparator (`nanoda` + `con-ron`)

## References

- L. Evens, *The cohomology ring of a finite group*, Trans. Amer. Math. Soc. **101** (1961), 224–239, https://doi.org/10.1090/S0002-9947-1961-0137742-1.
- B. B. Venkov, *Cohomology algebras for some classifying spaces*, Dokl. Akad. Nauk SSSR **127** (1959), 943–944.
- E. S. Golod, *The cohomology ring of a finite $p$-group*, Dokl. Akad. Nauk SSSR **125** (1959), 703–706.
- P. Etingof and V. Ostrik, *Finite tensor categories*, Mosc. Math. J. **4** (2004), no. 3, 627–654, https://arxiv.org/abs/math/0301027.

## License

Apache-2.0 (see `LICENSE`).
