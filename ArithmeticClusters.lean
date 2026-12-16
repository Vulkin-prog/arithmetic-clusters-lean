module

public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Ring.Parity
public import Mathlib.Basic.Real.Basic
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

/-!
# A signed diameter band of the run-start indicator

Proposition D.1, DOI 10.5281/zenodo.22877400.
Set L = m+3, so there are m+1 interior positions. Each support is
indexed by its translation and an even subset of the interior.
-/

open Finset
noncomputable section
namespace ArithmeticClusters
@[expose] public section

def evenPart (s : Finset ℕ) (f : ℕ → ℝ) : ℝ :=
  ∑ t ∈ s.powerset with Even t.card, ∏ i ∈ t, f i

theorem even_projection (s : Finset ℕ) (f : ℕ → ℝ) :
    2 * evenPart s f =
      ∏ i ∈ s, (1 + f i) + ∏ i ∈ s, (1 + -f i) := by
  rw [prod_one_add, prod_one_add (f := fun i => -f i), ← sum_add_distrib,
    evenPart, sum_filter, mul_sum]
  apply sum_congr rfl
  intro t _
  have h : ∏ i ∈ t, -f i = (-1:ℝ)^t.card * ∏ i ∈ t, f i := by
    simp only [← prod_const, ← prod_mul_distrib, neg_one_mul]
  rw [h, neg_one_pow_eq_ite]
  split <;> ring

def flat (s : Finset ℕ) (f : ℕ → ℝ) : ℝ :=
  if ∀ i ∈ s, f i = 1 then 1 else if ∀ i ∈ s, f i = -1 then 1 else 0

theorem all_equal {s : Finset ℕ} {f : ℕ → ℝ}
    (hf : ∀ i ∈ s, f i = 1 ∨ f i = -1) :
    (∏ i ∈ s, (1+f i)) = if ∀ i ∈ s, f i = 1 then 2^s.card else 0 := by
  split
  next h =>
    rw [← prod_const]
    exact prod_congr rfl (fun i hi => by rw [h i hi]; norm_num)
  next h =>
    push Not at h
    obtain ⟨i,hi,hf'⟩ := h
    exact prod_eq_zero hi (by rw [(hf i hi).resolve_left hf']; ring)

theorem interior_identity (m : ℕ) (f : ℕ → ℝ)
    (hf : ∀ i, f i = 1 ∨ f i = -1) :
    evenPart (range (m+1)) f = 2^m * flat (range (m+1)) f := by
  have h₁ := all_equal (s := range (m+1)) (f := f) (fun i _ => hf i)
  have h₂ := all_equal (s := range (m+1)) (f := fun i => -f i) (by
    intro i _
    rcases hf i with hi|hi <;> simp [hi])
  have h := even_projection (range (m+1)) f
  rw [h₁, h₂, card_range, pow_succ] at h
  simp only [neg_eq_iff_eq_neg] at h
  unfold flat
  split
  next ha =>
    have hb : ¬∀ i ∈ range (m+1), f i = -1 := by
      intro hb
      have h0 : 0 ∈ range (m+1) := mem_range.mpr (by omega)
      linarith [ha 0 h0,hb 0 h0]
    rw [ite_eq_left ha, ite_eq_right hb] at h
    linarith
  next ha =>
    rw [ite_eq_right ha] at h
    split <;> rename_i hb
    · rw [ite_eq_left hb] at h
      linarith
    · rw [ite_eq_right hb] at h
      linarith

def inside (x : ℕ → ℝ) (n i : ℕ) : ℝ := x (n+i+1)

def endpoints (x : ℕ → ℝ) (m n : ℕ) : ℝ :=
  x n * x (n+(m+2))

def packet (x : ℕ → ℝ) (m n : ℕ) : ℝ :=
  endpoints x m n * evenPart (range (m+1)) (inside x n)

def G (x : ℕ → ℝ) (m n : ℕ) : ℝ :=
  endpoints x m n * flat (range (m+1)) (inside x n)

/-- There are exactly two placements of a shape whose diameter is L-1.
Its sign in the run-start expansion is negative only at translation zero. -/
theorem placements (m u : ℕ) : u + (m+2) ≤ m+3 ↔ u = 0 ∨ u = 1 := by omega

def band (x : ℕ → ℝ) (m U H : ℕ) : ℝ :=
  ∑ i ∈ range H, ((-(packet x m (U+i)) + packet x m (U+i+1)) / 2^(m+3))

theorem packet_eval {x : ℕ → ℝ} (hx : ∀ n, x n = 1 ∨ x n = -1) (m n : ℕ) :
    packet x m n = 2^m * G x m n := by
  rw [packet, interior_identity m (inside x n) (fun i => hx (n+i+1)), G]
  ring

theorem contribution {x : ℕ → ℝ} (hx : ∀ n, x n = 1 ∨ x n = -1) (m U H : ℕ) :
    band x m U H = (G x m (U+H) - G x m U) / 8 := by
  unfold band
  induction H with
  | zero => simp
  | succ h ih =>
    rw [sum_range_succ, ih, packet_eval hx, packet_eval hx, pow_add,
      show U + (h+1) = U+h+1 by omega]
    have hp : (2:ℝ)^m ≠ 0 := pow_ne_zero _ (by norm_num)
    field_simp
    ring


theorem G_bound {x : ℕ → ℝ} (hx : ∀ n, x n = 1 ∨ x n = -1) (m n : ℕ) :
    |G x m n| ≤ 1 := by
  have h : ∀ k, |x k| = 1 := by
    intro k
    rcases hx k with h|h <;> simp [h]
  unfold G endpoints
  rw [abs_mul, abs_mul, h, h, one_mul, one_mul]
  unfold flat
  split_ifs <;> norm_num

/-- The numerical constant does not depend on the word length or window. -/
theorem band_bound {x : ℕ → ℝ} (hx : ∀ n, x n = 1 ∨ x n = -1) (m U H : ℕ) :
    |band x m U H| ≤ 1/4 := by
  rw [contribution hx, abs_div, abs_of_pos (by norm_num : (0:ℝ) < 8)]
  have := abs_sub (G x m (U+H)) (G x m U)
  linarith [G_bound hx m U,G_bound hx m (U+H)]

theorem sharp :
    ∃ x : ℕ → ℝ, (∀ n, x n = 1 ∨ x n = -1) ∧ band x 0 0 1 = -1/4 := by
  let x : ℕ → ℝ := fun n => if n = 3 then -1 else 1
  have h : ∀ n, x n = 1 ∨ x n = -1 := by
    intro n
    unfold x
    split <;> simp
  refine ⟨x,h,?_⟩
  rw [contribution h]
  norm_num [G,endpoints,flat,range_one,inside,x]

theorem exchange (x : ℕ → ℝ) (m U H X : ℕ) :
    ∑ j ∈ range X, band x m (U+j) H = ∑ i ∈ range H, band x m (U+i) X := by
  unfold band
  rw [sum_comm]
  simp only [Nat.add_assoc,Nat.add_comm,Nat.add_left_comm]

theorem average_bound {x : ℕ → ℝ} (hx : ∀ n, x n = 1 ∨ x n = -1) (m U H X : ℕ) :
    |∑ j ∈ range X, band x m (U+j) H| ≤ (min X H : ℕ) / (4:ℝ) := by
  have h : ∀ I J, |∑ j ∈ range I, band x m (U+j) J| ≤ (I:ℝ) / 4 := by
    intro I J
    refine (abs_sum_le_sum_abs _ _).trans ((sum_le_sum
      (fun j _ => band_bound hx m (U+j) J)).trans ?_)
    rw [sum_const, card_range, nsmul_eq_mul]
    exact le_of_eq (by ring)
  rcases le_total X H with hle | hle
  · rw [min_eq_left hle]
    exact h X H
  · rw [min_eq_right hle, exchange]
    exact h H X

end
end ArithmeticClusters
