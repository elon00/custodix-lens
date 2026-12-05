import LeanVerify.Invariants
namespace LeanVerify
theorem custodix_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : custodix_lensMint st amt val = none := by
  simp [custodix_lensMint, hLock]

theorem custodix_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * custodix_lensUnitCostWei) : custodix_lensMint st amt val = none := by
  unfold custodix_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem custodix_lens_zero_owner_rejected (st : ContractState) :
    custodix_lensAcceptOwner st 0 = none := by
  simp [custodix_lensAcceptOwner]
end LeanVerify
