import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (hn : 0 < n),
    let rad := n.primeFactors.prod (fun p => p)
    let missingPrimeExists : ∃ p : ℕ, Nat.Prime p ∧ ¬ p ∣ n := by
      obtain ⟨p, hnp, hp⟩ := Nat.exists_infinite_primes (n + 1)
      exact ⟨p, hp, fun hpd =>
        (Nat.not_le_of_gt (Nat.lt_of_succ_le hnp)) (Nat.le_of_dvd hn hpd)⟩
    let q := Nat.find missingPrimeExists
    let unitarySum := (n.divisors.filter (fun d => Nat.Coprime d (n / d))).sum (fun d => d)
    let squarefreeSum := (n.divisors.filter Squarefree).sum (fun d => d)
    n / rad < q → 2 * n ≤ unitarySum + squarefreeSum
