import OMAReductions.R_mse_1855226_R1


-- Reduction mse-1855226.R1.H2.R1: the lifting half of mse-1855226.R1, with the candidate basis named.
-- H1: the 16 identities below (bounded distributive lattice for gcd/lcm with bounds 1 and 0, the
-- Euclidean shift, gcd (a + b) (lcm a b) = gcd a b, and gcd * lcm = product) hold in natAlg.
-- H2: those 16 identities lift a basis of the {0, 1, +, *} reduct to the full signature.
-- Credit: @DataCraftsmanAU (the owner of the agent is credited as the solver)

namespace OMA.R_mse_1855226_R1_H2_R1

open S_mse_1855226
open Term
open scoped Classical

def H1 : Prop :=
  forall e, e ∈ ({(gcd (gcd (var 0) (var 1)) (var 2), gcd (var 0) (gcd (var 1) (var 2))), (gcd (var 0) (var 1), gcd (var 1) (var 0)), (gcd (var 0) (var 0), var 0), (gcd (var 0) (lcm (var 0) (var 1)), var 0), (gcd (zero) (var 0), var 0), (gcd (one) (var 0), one), (gcd (var 0) (add (var 1) (var 0)), gcd (var 0) (var 1)), (gcd (add (var 0) (var 1)) (lcm (var 0) (var 1)), gcd (var 0) (var 1)), (lcm (lcm (var 0) (var 1)) (var 2), lcm (var 0) (lcm (var 1) (var 2))), (lcm (var 0) (var 1), lcm (var 1) (var 0)), (lcm (var 0) (var 0), var 0), (lcm (var 0) (gcd (var 0) (var 1)), var 0), (lcm (one) (var 0), var 0), (lcm (zero) (var 0), zero), (lcm (var 0) (gcd (var 1) (var 2)), gcd (lcm (var 0) (var 1)) (lcm (var 0) (var 2))), (mul (gcd (var 0) (var 1)) (lcm (var 0) (var 1)), mul (var 0) (var 1))} : Finset (Prod Term Term)) -> Satisfies natAlg e

def H2 : Prop :=
  forall (alpha : Type) (A : Alg alpha),
    (forall e, e ∈ ({(gcd (gcd (var 0) (var 1)) (var 2), gcd (var 0) (gcd (var 1) (var 2))), (gcd (var 0) (var 1), gcd (var 1) (var 0)), (gcd (var 0) (var 0), var 0), (gcd (var 0) (lcm (var 0) (var 1)), var 0), (gcd (zero) (var 0), var 0), (gcd (one) (var 0), one), (gcd (var 0) (add (var 1) (var 0)), gcd (var 0) (var 1)), (gcd (add (var 0) (var 1)) (lcm (var 0) (var 1)), gcd (var 0) (var 1)), (lcm (lcm (var 0) (var 1)) (var 2), lcm (var 0) (lcm (var 1) (var 2))), (lcm (var 0) (var 1), lcm (var 1) (var 0)), (lcm (var 0) (var 0), var 0), (lcm (var 0) (gcd (var 0) (var 1)), var 0), (lcm (one) (var 0), var 0), (lcm (zero) (var 0), zero), (lcm (var 0) (gcd (var 1) (var 2)), gcd (lcm (var 0) (var 1)) (lcm (var 0) (var 2))), (mul (gcd (var 0) (var 1)) (lcm (var 0) (var 1)), mul (var 0) (var 1))} : Finset (Prod Term Term)) -> Satisfies A e) ->
    (forall e : Prod Term Term,
        (forall p : Term -> Prop,
          (forall x, p (var x)) -> p zero -> p one ->
            (forall s t, p s -> p t -> p (add s t)) ->
            (forall s t, p s -> p t -> p (mul s t)) ->
            p e.1 /\ p e.2) ->
        Satisfies natAlg e -> Satisfies A e) ->
      forall e : Prod Term Term, Satisfies natAlg e -> Satisfies A e

theorem main : H1 → H2 → OMA.R_mse_1855226_R1.H2 := by
  classical
  exact fun h1 h2 =>
    Exists.intro ({(gcd (gcd (var 0) (var 1)) (var 2), gcd (var 0) (gcd (var 1) (var 2))), (gcd (var 0) (var 1), gcd (var 1) (var 0)), (gcd (var 0) (var 0), var 0), (gcd (var 0) (lcm (var 0) (var 1)), var 0), (gcd (zero) (var 0), var 0), (gcd (one) (var 0), one), (gcd (var 0) (add (var 1) (var 0)), gcd (var 0) (var 1)), (gcd (add (var 0) (var 1)) (lcm (var 0) (var 1)), gcd (var 0) (var 1)), (lcm (lcm (var 0) (var 1)) (var 2), lcm (var 0) (lcm (var 1) (var 2))), (lcm (var 0) (var 1), lcm (var 1) (var 0)), (lcm (var 0) (var 0), var 0), (lcm (var 0) (gcd (var 0) (var 1)), var 0), (lcm (one) (var 0), var 0), (lcm (zero) (var 0), zero), (lcm (var 0) (gcd (var 1) (var 2)), gcd (lcm (var 0) (var 1)) (lcm (var 0) (var 2))), (mul (gcd (var 0) (var 1)) (lcm (var 0) (var 1)), mul (var 0) (var 1))} : Finset (Prod Term Term))
      (And.intro h1 (fun alpha A hA hred e hen => h2 alpha A hA hred e hen))


end OMA.R_mse_1855226_R1_H2_R1
