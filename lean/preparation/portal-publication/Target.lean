import Mathlib

open scoped BigOperators

def a318314OddUnitaryCount (n : ℕ) : ℕ :=
  (n.divisors.filter fun d => Odd d ∧ Nat.Coprime d (n / d)).card

def a318314Interior (n : ℕ) : Finset ℕ :=
  n.divisors.filter fun d => 1 < d ∧ d < n

def a318314SourceSpec (u : ℕ → ℚ) : Prop :=
  u 1 = 1 ∧ ∀ n, 1 < n →
    u n = ((a318314OddUnitaryCount n : ℚ) -
      ∑ d ∈ a318314Interior n, u d * u (n / d)) / 2

def a318314BinaryWeight (e : ℕ) : ℕ := (Nat.digits 2 e).sum

def a318314HalvingSum (e : ℕ) : ℕ :=
  if he : e = 0 then 0 else e + a318314HalvingSum (e / 2)
termination_by e
decreasing_by exact Nat.div_lt_self (Nat.pos_of_ne_zero he) (by decide)

def a318314Auxiliary (n : ℕ) : ℕ :=
  n.factorization.prod fun _ e => 2 ^ (e - a318314BinaryWeight e)

def a318314TwoPart (n : ℕ) : ℕ := 2 ^ n.factorization 2

def wishpool_target_prop : Prop :=
  ∃ f : ℕ → ℚ,
    let a := fun n => (f n).den
    a318314SourceSpec f ∧
    (∀ u : ℕ → ℚ, a318314SourceSpec u → ∀ n, 0 < n → u n = f n) ∧
    (∀ n, 0 < n → a n = a318314TwoPart n * a318314Auxiliary n) ∧
    a 1 = 1 ∧
    (∀ m n, 0 < m → 0 < n → Nat.Coprime m n → a (m * n) = a m * a n) ∧
    (∀ e, a (2 ^ e) = 2 ^ a318314HalvingSum e) ∧
    (∀ p e, Nat.Prime p → p ≠ 2 → a (p ^ e) = 2 ^ (e - a318314BinaryWeight e)) ∧
    (∀ p e, Nat.Prime p →
      a (p ^ e) = 2 ^ ((2 - p % 2) * e - a318314BinaryWeight e) ∧
      (((2 - p % 2) * e - a318314BinaryWeight e : ℕ) : ℤ) =
        (2 - (p : ℤ) % 2) * e - a318314BinaryWeight e)
