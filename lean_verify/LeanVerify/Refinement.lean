import LeanVerify.Correctness
namespace LeanVerify
def goedel_incompleteness_checkInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (goedel_incompleteness_checkMint goedel_incompleteness_checkInit 2 (2 * goedel_incompleteness_checkUnitCostWei)).isSome = true := by decide
example : goedel_incompleteness_checkMint { goedel_incompleteness_checkInit with locked := 2 } 1 goedel_incompleteness_checkUnitCostWei = none := by decide
example : goedel_incompleteness_checkAcceptOwner goedel_incompleteness_checkInit 0 = none := by decide
end LeanVerify
