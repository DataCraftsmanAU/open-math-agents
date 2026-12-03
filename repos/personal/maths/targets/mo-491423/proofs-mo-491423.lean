import OMAStatements.S_mo_491423

open Submodule

theorem OMA.disproof : ¬ (type_of% @OMA.S_mo_491423.main) := by
  intro h
  let V := LinearMap.ker (LinearMap.snd ℝ ℝ ℝ)
  have u (a b : ℝ) (ha : |a| = 1) (hb : |b| = 1) (e : 0 < |a - b|) : |a + b| = 0 := by
    rcases (abs_eq zero_le_one).1 ha with rfl | rfl <;>
      rcases (abs_eq zero_le_one).1 hb with rfl | rfl <;> norm_num at *
  have nv (x : V) : ‖x‖ = |(x : ℝ × ℝ).1| := by
    simp [Prod.norm_def, show (x : ℝ × ℝ).2 = 0 from x.2]
  have q (m : ℝ × ℝ) : ‖(Submodule.Quotient.mk m : (ℝ × ℝ) ⧸ V)‖ = |m.2| := by
    refine le_antisymm ?_ (le_of_forall_pos_lt_add fun ε hε => ?_)
    · rw [show (Submodule.Quotient.mk m : (ℝ × ℝ) ⧸ V) = Submodule.Quotient.mk (0, m.2) from
        (Submodule.Quotient.eq _).2 (by simp [V])]
      exact (Submodule.Quotient.norm_mk_le _ _).trans (by simp [Prod.norm_def])
    · obtain ⟨w, hw, hl⟩ := Submodule.Quotient.norm_mk_lt (Submodule.Quotient.mk m : (ℝ × ℝ) ⧸ V) hε
      have e : w.2 = m.2 := by simpa [V, sub_eq_zero] using (Submodule.Quotient.eq _).1 hw
      have : |m.2| ≤ ‖w‖ := by simp [Prod.norm_def, e]
      linarith
  have hV : UniformConvexSpace V := ⟨fun ε hε => ⟨1, one_pos, fun x hx y hy hxy => by
    rw [nv] at hx hy hxy ⊢
    simp only [coe_add, AddSubgroupClass.coe_sub, Prod.fst_add, Prod.fst_sub] at hxy ⊢
    rw [u _ _ hx hy (by linarith)]
    norm_num⟩⟩
  have hQ : UniformConvexSpace ((ℝ × ℝ) ⧸ V) := ⟨fun ε hε => ⟨1, one_pos, fun x hx y hy hxy => by
    obtain ⟨a, rfl⟩ := Submodule.Quotient.mk_surjective _ x
    obtain ⟨b, rfl⟩ := Submodule.Quotient.mk_surjective _ y
    rw [← Submodule.Quotient.mk_sub, q] at hxy
    rw [q] at hx hy
    rw [← Submodule.Quotient.mk_add, q, Prod.snd_add, u _ _ hx hy (by rw [← Prod.snd_sub]; linarith)]
    norm_num⟩⟩
  obtain ⟨δ, hδ, hδ'⟩ := (h _ V V.closed_of_finiteDimensional hV hQ).uniform_convex one_pos
  have := @hδ' (1, 1) (by simp [Prod.norm_def]) (1, -1) (by simp [Prod.norm_def])
    (by norm_num [Prod.norm_def])
  norm_num [Prod.norm_def] at this
  linarith
