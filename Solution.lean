/-
Copyright 2026 The Formal Conjectures Authors.
Modifications Copyright 2026 Eonwoo Yoo.

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    https://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
-/
module

public import EvensVenkov

@[expose] public section

/-!
# Proved Solution

Supplies a complete, sorry-free, universe-polymorphic Lean 4 proof of the Evens–Venkov theorem
(`HopfAlgebraCohomology.cohomologyRing_finiteType_monoidAlgebra`) matching `Challenge.lean`
verbatim and using only the three standard Lean axioms (`propext`, `Quot.sound`,
`Classical.choice`).
-/

open Bialgebra

universe u

namespace HopfAlgebraCohomology

theorem cohomologyRing_finiteType_monoidAlgebra (k : Type u) [Field k] (G : Type u) [Group G]
    [Finite G] : Algebra.FiniteType k (cohomologyRing k (MonoidAlgebra k G)) :=
  EvensVenkov.evens_venkov_proved k G

end HopfAlgebraCohomology
