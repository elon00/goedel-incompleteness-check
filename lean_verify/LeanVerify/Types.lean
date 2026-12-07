-- Grounded in goedel-incompleteness-check (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def goedel_incompleteness_checkUnitCostWei : Nat := 100000
def goedel_incompleteness_checkMaxCap : Nat := 10000
def goedel_incompleteness_checkDecimals : Nat := 18
inductive GoedelIncompletenessCheckErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
