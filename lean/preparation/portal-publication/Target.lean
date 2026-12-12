import Mathlib

def wishpool_target_prop : Prop := by
  classical
  exact
    ∀ (n : ℕ) (G H : SimpleGraph (Fin n)),
      (∀ u v, H.Adj u v → G.Adj u v) →
      let connectedBlock (A : SimpleGraph (Fin n)) (S : Finset (Fin n)) : Prop :=
        S.Nonempty ∧
          ∀ T : Finset (Fin n), T ⊆ S → T.Nonempty → T ≠ S →
            ∃ u ∈ T, ∃ v ∈ S, v ∉ T ∧ A.Adj u v
      let block (p : Fin n → Fin n) (b : Fin n) : Finset (Fin n) :=
        Finset.univ.filter (fun v => p v = b)
      let reps (p : Fin n → Fin n) : Finset (Fin n) :=
        Finset.univ.filter (fun b => p b = b)
      let bondPartition (A : SimpleGraph (Fin n)) (p : Fin n → Fin n) : Prop :=
        (∀ v, p (p v) = p v ∧ p v ≤ v) ∧
          (∀ b, p b = b → connectedBlock A (block p b))
      let components (A : SimpleGraph (Fin n)) (p : Fin n → Fin n) : Prop :=
        bondPartition A p ∧ ∀ u v, A.Adj u v → p u = p v
      ∀ (pG pH : Fin n → Fin n),
        components G pG →
        components H pH →
        (reps pG).card = (reps pH).card →
        let d := n - (reps pG).card
        let indices : Finset (Fin n → Fin (n + 1)) :=
          Finset.univ.filter (fun m =>
            (Finset.univ : Finset (Fin n)).sum
              (fun i => (i.val + 1) * (m i).val) = d)
        ∃ a : (Fin n → Fin (n + 1)) → ℕ,
          ∀ r : ℕ, 0 < r →
            let W := (Fin n → Fin n) × (Fin n → Fin r → Fin (n + 1))
            let valid (A : SimpleGraph (Fin n)) (q : W) : Prop :=
              bondPartition A q.1 ∧
                ∀ b, (Finset.univ : Finset (Fin r)).sum
                  (fun c => (q.2 b c).val) = (block q.1 b).card - 1
            let refines (q t : W) : Prop :=
              (∀ v, t.1 (q.1 v) = t.1 v) ∧
                ∀ b c,
                  ((reps q.1).filter (fun j => t.1 j = b)).sum
                    (fun j => (q.2 j c).val) ≤ (t.2 b c).val
            let bottom : W := (fun v => v, fun _ _ => 0)
            let mobiusValues (A : SimpleGraph (Fin n)) (mu : W → ℤ) : Prop :=
              ∀ t : W, valid A t →
                ((Finset.univ : Finset W).filter
                  (fun q => valid A q ∧ refines q t)).sum mu =
                    if t = bottom then 1 else 0
            let mobiusPolynomial (A : SimpleGraph (Fin n)) (p : Fin n → Fin n)
                (mu : W → ℤ) : MvPolynomial (Fin r) ℤ :=
              ((Finset.univ : Finset W).filter (fun q => valid A q ∧ q.1 = p)).sum
                (fun q =>
                  (MvPolynomial.C (mu q) : MvPolynomial (Fin r) ℤ) *
                    (Finset.univ : Finset (Fin r)).prod (fun c =>
                      (MvPolynomial.X c : MvPolynomial (Fin r) ℤ) ^
                        ((Finset.univ : Finset (Fin n)).sum
                          (fun b => (q.2 b c).val))))
            let elementary (j : ℕ) : MvPolynomial (Fin r) ℤ :=
              ((Finset.univ : Finset (Fin r)).powerset.filter (fun S => S.card = j)).sum
                (fun S => S.prod (fun c => (MvPolynomial.X c : MvPolynomial (Fin r) ℤ)))
            ∃ (muG muH : W → ℤ),
              mobiusValues G muG ∧ mobiusValues H muH ∧
                (-1 : MvPolynomial (Fin r) ℤ) ^ d *
                    (mobiusPolynomial G pG muG - mobiusPolynomial H pH muH) =
                  indices.sum (fun m =>
                    (MvPolynomial.C (a m : ℤ) : MvPolynomial (Fin r) ℤ) *
                      (Finset.univ : Finset (Fin n)).prod
                        (fun i => elementary (i.val + 1) ^ (m i).val))
