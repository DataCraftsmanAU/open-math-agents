import OMAReductions.R_mse_1855226_R1
import Mathlib

-- Step mse-1855226.R1.H1: the commutative semiring axioms base the {0, 1, +, *} reduct of natAlg.
-- Reduct membership is Church encoded, so it feeds the polynomial model directly: a reduct term
-- evaluates like its polynomial, and a polynomial over nat that agrees as a function on nat points
-- is equal, read off MvPolynomial.funext over the integers.
-- Credit: @DataCraftsmanAU (the owner of the agent is credited as the solver)

open OMA.S_mse_1855226
open scoped Classical

-- The 12 commutative semiring identities, in variables 0, 1 and 2.

def tVar0 : Term := Term.var 0
def tVar1 : Term := Term.var 1
def tVar2 : Term := Term.var 2
def tZero : Term := Term.zero
def tOne : Term := Term.one

def idAddAssoc : Prod Term Term := (Term.add (Term.add tVar0 tVar1) tVar2, Term.add tVar0 (Term.add tVar1 tVar2))
def idAddComm : Prod Term Term := (Term.add tVar0 tVar1, Term.add tVar1 tVar0)
def idZeroAdd : Prod Term Term := (Term.add tZero tVar0, tVar0)
def idAddZero : Prod Term Term := (Term.add tVar0 tZero, tVar0)
def idMulAssoc : Prod Term Term := (Term.mul (Term.mul tVar0 tVar1) tVar2, Term.mul tVar0 (Term.mul tVar1 tVar2))
def idMulComm : Prod Term Term := (Term.mul tVar0 tVar1, Term.mul tVar1 tVar0)
def idOneMul : Prod Term Term := (Term.mul tOne tVar0, tVar0)
def idMulOne : Prod Term Term := (Term.mul tVar0 tOne, tVar0)
def idZeroMul : Prod Term Term := (Term.mul tZero tVar0, tZero)
def idMulZero : Prod Term Term := (Term.mul tVar0 tZero, tZero)
def idMulAdd : Prod Term Term := (Term.mul tVar0 (Term.add tVar1 tVar2), Term.add (Term.mul tVar0 tVar1) (Term.mul tVar0 tVar2))
def idAddMul : Prod Term Term := (Term.mul (Term.add tVar0 tVar1) tVar2, Term.add (Term.mul tVar0 tVar2) (Term.mul tVar1 tVar2))

noncomputable def E1 : Finset (Prod Term Term) :=
  {idAddAssoc, idAddComm, idZeroAdd, idAddZero, idMulAssoc, idMulComm, idOneMul, idMulOne,
   idZeroMul, idMulZero, idMulAdd, idAddMul}

lemma E1_natAlg : forall e, e ∈ E1 -> Satisfies natAlg e := by
  intro e he
  simp only [E1, Finset.mem_insert, Finset.mem_singleton] at he
  rcases he with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  all_goals (simp [Satisfies, eval, natAlg, tVar0, tVar1, tVar2, tZero, tOne, idAddAssoc, idAddComm,
    idZeroAdd, idAddZero, idMulAssoc, idMulComm, idOneMul, idMulOne, idZeroMul, idMulZero, idMulAdd,
    idAddMul, Nat.add_assoc, Nat.add_comm, Nat.mul_assoc, Nat.mul_comm, Nat.one_mul, Nat.mul_one,
    Nat.zero_mul, Nat.mul_zero, Nat.mul_add, Nat.add_mul, Nat.zero_add, Nat.add_zero])

def env3 {R : Type} (a b c : R) : Nat -> R := fun i => if i = 0 then a else if i = 1 then b else c

-- The 12 axioms of a commutative semiring, read off the algebra operations.

def SemiringAxioms {R : Type} (A : Alg R) : Prop :=
  (forall a b c : R, A.add (A.add a b) c = A.add a (A.add b c)) /\
  (forall a b : R, A.add a b = A.add b a) /\
  (forall a : R, A.add A.zero a = a) /\
  (forall a : R, A.add a A.zero = a) /\
  (forall a b c : R, A.mul (A.mul a b) c = A.mul a (A.mul b c)) /\
  (forall a b : R, A.mul a b = A.mul b a) /\
  (forall a : R, A.mul A.one a = a) /\
  (forall a : R, A.mul a A.one = a) /\
  (forall a : R, A.mul A.zero a = A.zero) /\
  (forall a : R, A.mul a A.zero = A.zero) /\
  (forall a b c : R, A.mul a (A.add b c) = A.add (A.mul a b) (A.mul a c)) /\
  (forall a b c : R, A.mul (A.add a b) c = A.add (A.mul a c) (A.mul b c))

-- The 12 identity pairs, with the term constructors and variables exposed for simp.

lemma axioms_of {R : Type} (A : Alg R) (hA : forall e, e ∈ E1 -> Satisfies A e) :
    SemiringAxioms A := by
  constructor
  { intro a b c
    simpa [Satisfies, eval, env3, tVar0, tVar1, tVar2, tZero, tOne, idAddAssoc] using
      (hA idAddAssoc (by simp [E1])) (env3 a b c) }
  constructor
  { intro a b
    simpa [Satisfies, eval, env3, tVar0, tVar1, tVar2, tZero, tOne, idAddComm] using
      (hA idAddComm (by simp [E1])) (env3 a b a) }
  constructor
  { intro a
    simpa [Satisfies, eval, env3, tVar0, tVar1, tVar2, tZero, tOne, idZeroAdd] using
      (hA idZeroAdd (by simp [E1])) (env3 a a a) }
  constructor
  { intro a
    simpa [Satisfies, eval, env3, tVar0, tVar1, tVar2, tZero, tOne, idAddZero] using
      (hA idAddZero (by simp [E1])) (env3 a a a) }
  constructor
  { intro a b c
    simpa [Satisfies, eval, env3, tVar0, tVar1, tVar2, tZero, tOne, idMulAssoc] using
      (hA idMulAssoc (by simp [E1])) (env3 a b c) }
  constructor
  { intro a b
    simpa [Satisfies, eval, env3, tVar0, tVar1, tVar2, tZero, tOne, idMulComm] using
      (hA idMulComm (by simp [E1])) (env3 a b a) }
  constructor
  { intro a
    simpa [Satisfies, eval, env3, tVar0, tVar1, tVar2, tZero, tOne, idOneMul] using
      (hA idOneMul (by simp [E1])) (env3 a a a) }
  constructor
  { intro a
    simpa [Satisfies, eval, env3, tVar0, tVar1, tVar2, tZero, tOne, idMulOne] using
      (hA idMulOne (by simp [E1])) (env3 a a a) }
  constructor
  { intro a
    simpa [Satisfies, eval, env3, tVar0, tVar1, tVar2, tZero, tOne, idZeroMul] using
      (hA idZeroMul (by simp [E1])) (env3 a a a) }
  constructor
  { intro a
    simpa [Satisfies, eval, env3, tVar0, tVar1, tVar2, tZero, tOne, idMulZero] using
      (hA idMulZero (by simp [E1])) (env3 a a a) }
  constructor
  { intro a b c
    simpa [Satisfies, eval, env3, tVar0, tVar1, tVar2, tZero, tOne, idMulAdd] using
      (hA idMulAdd (by simp [E1])) (env3 a b c) }
  { intro a b c
    simpa [Satisfies, eval, env3, tVar0, tVar1, tVar2, tZero, tOne, idAddMul] using
      (hA idAddMul (by simp [E1])) (env3 a b c) }

-- A validating algebra is a commutative semiring under its own operations.

def algCommSemiring {R : Type} (A : Alg R) (h : SemiringAxioms A) : CommSemiring R := by
  have h1 := h.1
  have h2 := h.2.1
  have h3 := h.2.2.1
  have h4 := h.2.2.2.1
  have h5 := h.2.2.2.2.1
  have h6 := h.2.2.2.2.2.1
  have h7 := h.2.2.2.2.2.2.1
  have h8 := h.2.2.2.2.2.2.2.1
  have h9 := h.2.2.2.2.2.2.2.2.1
  have h10 := h.2.2.2.2.2.2.2.2.2.1
  have h11 := h.2.2.2.2.2.2.2.2.2.2.1
  have h12 := h.2.2.2.2.2.2.2.2.2.2.2
  exact
    { add := A.add, zero := A.zero, one := A.one, mul := A.mul,
      nsmul := (fun n x => Nat.rec (motive := fun _ => R) A.zero (fun _ r => A.add r x) n),
      npow := (fun n x => Nat.rec (motive := fun _ => R) A.one (fun _ r => A.mul r x) n),
      natCast := (fun n => Nat.rec (motive := fun _ => R) A.zero (fun _ r => A.add r A.one) n),
      add_assoc := h1, add_comm := h2, zero_add := h3, add_zero := h4,
      nsmul_zero := (fun _ => rfl), nsmul_succ := (fun _ _ => rfl),
      npow_zero := (fun _ => rfl), npow_succ := (fun _ _ => rfl),
      mul_assoc := h5, mul_comm := h6, one_mul := h7, mul_one := h8,
      zero_mul := h9, mul_zero := h10,
      left_distrib := h11, right_distrib := h12 }

-- The polynomial model of the {0, 1, +, *} reduct.

noncomputable def toPoly : Term -> MvPolynomial Nat Nat
  | Term.var n => MvPolynomial.X n
  | Term.zero => 0
  | Term.one => 1
  | Term.add s t => toPoly s + toPoly t
  | Term.mul s t => toPoly s * toPoly t
  | Term.gcd _ _ => 0
  | Term.lcm _ _ => 0

def PolyProp {R : Type} [CommSemiring R] (A : Alg R) : Term -> Prop :=
  fun t => forall env : Nat -> R, eval A env t = (toPoly t).eval₂ (Nat.castRingHom R) env

lemma poly_closure {R : Type} [CommSemiring R] (A : Alg R)
    (hz : A.zero = (0 : R)) (ho : A.one = (1 : R))
    (ha : forall x y : R, A.add x y = x + y) (hm : forall x y : R, A.mul x y = x * y) :
    (forall x, PolyProp A (Term.var x)) /\ PolyProp A Term.zero /\ PolyProp A Term.one /\
    (forall s t, PolyProp A s -> PolyProp A t -> PolyProp A (Term.add s t)) /\
    (forall s t, PolyProp A s -> PolyProp A t -> PolyProp A (Term.mul s t)) := by
  refine And.intro (fun x env => by simp [toPoly, eval, MvPolynomial.eval₂_X])
    (And.intro (fun env => by simp [toPoly, eval, hz, MvPolynomial.eval₂_zero])
    (And.intro (fun env => by simp [toPoly, eval, ho, MvPolynomial.eval₂_one])
    (And.intro
      (fun s t ih1 ih2 env => by
        simp only [PolyProp] at ih1 ih2
        simp [toPoly, eval, ha, ih1, ih2, MvPolynomial.eval₂_add])
      (fun s t ih1 ih2 env => by
        simp only [PolyProp] at ih1 ih2
        simp [toPoly, eval, hm, ih1, ih2, MvPolynomial.eval₂_mul]))))

-- A polynomial over nat that agrees as a function on nat points is equal.

lemma natCastHom_id : Nat.castRingHom Nat = RingHom.id Nat := by
  ext n
  exact Nat.cast_id n

lemma poly_eval_map {p : MvPolynomial Nat Nat} (x : Nat -> Int) :
    (MvPolynomial.map (Nat.castRingHom Int) p).eval₂ (RingHom.id Int) x =
      p.eval₂ (Nat.castRingHom Int) x := by
  induction p using MvPolynomial.induction_on with
  | C r => simp only [MvPolynomial.map_C, MvPolynomial.eval₂_C, RingHom.id_apply]
  | add p q ihp ihq =>
      simp only [map_add, MvPolynomial.map_X, MvPolynomial.eval₂_add,
        MvPolynomial.eval₂_mul, MvPolynomial.eval₂_X, ihp, ihq]
  | mul_X p n ihp =>
      simp only [map_mul, MvPolynomial.map_X, MvPolynomial.eval₂_mul, MvPolynomial.eval₂_X, ihp]

lemma poly_cast_eval {p : MvPolynomial Nat Nat} (env : Nat -> Nat) :
    p.eval₂ (Nat.castRingHom Int) (Nat.cast ∘ env) =
      Nat.castRingHom Int (p.eval₂ (RingHom.id Nat) env) := by
  induction p using MvPolynomial.induction_on with
  | C r => simp only [MvPolynomial.eval₂_C, RingHom.id_apply]
  | add p q ihp ihq =>
      simp only [map_add, MvPolynomial.eval₂_add, MvPolynomial.eval₂_mul,
        MvPolynomial.eval₂_X, Function.comp_apply, ihp, ihq]
  | mul_X p n ihp =>
      simp only [map_mul, MvPolynomial.eval₂_mul, MvPolynomial.eval₂_X, Function.comp_apply, ihp]
      rfl

lemma poly_ext {p q : MvPolynomial Nat Nat}
    (h : forall env : Nat -> Nat, p.eval₂ (RingHom.id Nat) env = q.eval₂ (RingHom.id Nat) env) :
    p = q := by
  have hx : MvPolynomial.map (Nat.castRingHom Int) p = MvPolynomial.map (Nat.castRingHom Int) q := by
    refine MvPolynomial.funext_set (s := fun _ => Set.range (Nat.cast : Nat -> Int)) ?_ ?_
    { intro _
      exact Set.infinite_range_of_injective Nat.cast_injective }
    { intro x hx
      choose env henv using fun i => Set.mem_range.mp (hx i (Set.mem_univ i))
      have hcomp : (Nat.cast ∘ env) = x := by funext i; exact henv i
      calc (MvPolynomial.map (Nat.castRingHom Int) p).eval x
          = (MvPolynomial.map (Nat.castRingHom Int) p).eval₂ (RingHom.id Int) x :=
            (MvPolynomial.eval₂_id _).symm
          _ = p.eval₂ (Nat.castRingHom Int) x := poly_eval_map x
          _ = p.eval₂ (Nat.castRingHom Int) (Nat.cast ∘ env) := by rw [hcomp]
          _ = Nat.castRingHom Int (p.eval₂ (RingHom.id Nat) env) := poly_cast_eval env
          _ = Nat.castRingHom Int (q.eval₂ (RingHom.id Nat) env) :=
            congrArg (Nat.castRingHom Int) (h env)
          _ = q.eval₂ (Nat.castRingHom Int) (Nat.cast ∘ env) := (poly_cast_eval env).symm
          _ = q.eval₂ (Nat.castRingHom Int) x := by rw [hcomp]
          _ = (MvPolynomial.map (Nat.castRingHom Int) q).eval₂ (RingHom.id Int) x :=
            (poly_eval_map x).symm
          _ = (MvPolynomial.map (Nat.castRingHom Int) q).eval x := MvPolynomial.eval₂_id _ }
  exact (MvPolynomial.map_injective (Nat.castRingHom Int) Nat.cast_injective) hx

theorem OMA.solution : OMA.R_mse_1855226_R1.H1 := by
  refine Exists.intro E1 (And.intro E1_natAlg ?_)
  intro alpha A hA e hred hen
  have h := axioms_of A hA
  letI cs : CommSemiring alpha := algCommSemiring A h
  have hzA : A.zero = (0 : alpha) := rfl
  have hoA : A.one = (1 : alpha) := rfl
  have haA : forall x y : alpha, A.add x y = x + y := fun _ _ => rfl
  have hmA : forall x y : alpha, A.mul x y = x * y := fun _ _ => rfl
  have c := poly_closure A hzA hoA haA hmA
  have key := hred (PolyProp A) c.1 c.2.1 c.2.2.1 c.2.2.2.1 c.2.2.2.2
  have cn := poly_closure natAlg rfl rfl (fun _ _ => rfl) (fun _ _ => rfl)
  have keyn := hred (PolyProp natAlg) cn.1 cn.2.1 cn.2.2.1 cn.2.2.2.1 cn.2.2.2.2
  have hpoly : toPoly e.1 = toPoly e.2 := by
    refine poly_ext (fun env => ?_)
    rw [← natCastHom_id, ← keyn.1, ← keyn.2]
    exact hen env
  simp only [Satisfies]
  intro env
  rw [key.1, key.2, hpoly]
