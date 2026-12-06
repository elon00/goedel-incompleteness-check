import LeanVerify.Invariants
namespace LeanVerify
theorem goedel_incompleteness_check_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : goedel_incompleteness_checkMint st amt val = none := by
  simp [goedel_incompleteness_checkMint, hLock]

theorem goedel_incompleteness_check_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * goedel_incompleteness_checkUnitCostWei) : goedel_incompleteness_checkMint st amt val = none := by
  unfold goedel_incompleteness_checkMint
  simp [Nat.not_le_of_lt hUnder]

theorem goedel_incompleteness_check_zero_owner_rejected (st : ContractState) :
    goedel_incompleteness_checkAcceptOwner st 0 = none := by
  simp [goedel_incompleteness_checkAcceptOwner]
end LeanVerify
