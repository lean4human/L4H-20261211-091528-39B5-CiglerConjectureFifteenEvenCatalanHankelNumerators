import Mathlib

def wishpool_target_prop : Prop :=
  let catalan : PowerSeries ℂ :=
    PowerSeries.catalanSeries.map (Nat.castRingHom ℂ)
  let catalanPowerCoeff : ℕ → ℤ → ℂ := fun r t =>
    if 0 ≤ t then PowerSeries.coeff t.toNat (catalan ^ r) else 0
  let hankel : ℕ → ℤ → ℕ → ℂ := fun r m n =>
    (Matrix.of fun i j : Fin n => catalanPowerCoeff r ((i : ℤ) + j + m)).det
  let secondPolygonal : ℤ → ℤ → ℚ := fun j t =>
    (t : ℚ) * (((j : ℚ) - 2) * (t : ℚ) + ((j : ℚ) - 4)) / 2
  let palindromic : Polynomial ℂ → ℕ → Prop := fun p d =>
    ∀ x : ℂ, x ≠ 0 → x ^ d * p.eval x⁻¹ = p.eval x
  let skewPalindromic : Polynomial ℂ → ℕ → Prop := fun p d =>
    ∀ x : ℂ, x ≠ 0 → x ^ d * p.eval x⁻¹ = -p.eval x
  ∀ k m : ℤ, 1 ≤ k → 1 - k ≤ m →
    ∃ p : Polynomial ℂ, ∃ d : ℕ,
      (1 - (-1 : PowerSeries ℂ) ^ (k.toNat.choose 2) * PowerSeries.X ^ k.toNat) ^
          ((k + m).toNat.choose 2 + 1) * PowerSeries.mk (hankel (2 * k).toNat m) =
        (p : PowerSeries ℂ) ∧
      p.degree = (d : WithBot ℕ) ∧
      (d : ℚ) = secondPolygonal (k + 2) (m + k - 1) ∧
      (palindromic p d ∨ skewPalindromic p d) ∧
      (k % 4 = 1 → palindromic p d) ∧
      (k % 4 = 0 → Odd m → palindromic p d) ∧
      (k % 4 = 0 → Even m → skewPalindromic p d) ∧
      (k % 4 = 2 → (m % 4 = 0 ∨ m % 4 = 3) → palindromic p d) ∧
      (k % 4 = 3 → (m % 4 = 1 ∨ m % 4 = 2) → palindromic p d)
