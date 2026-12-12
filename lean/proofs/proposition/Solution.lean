-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.Arith.Divisors.KarttunenA401714

open D5.S3.Arith.Divisors D5.S3.Arith.EulerFormDivisorSum in
theorem wishpool_solution : wishpool_target_prop := by
  intro n hn rad missingPrimeExists q unitarySum squarefreeSum hmissing
  apply UnitaryProductBridge.unitary_squarefree_ge_twice_of_support n hn.ne'
  intro p hp hp_le
  by_contra hp_not_dvd
  have hq_le : q ≤ p := Nat.find_min' missingPrimeExists ⟨hp, hp_not_dvd⟩
  exact (Nat.not_lt_of_ge (Nat.le_trans hq_le hp_le)) hmissing
