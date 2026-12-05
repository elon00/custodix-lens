-- Grounded in custodix-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def custodix_lensUnitCostWei : Nat := 100000
def custodix_lensMaxCap : Nat := 10000
def custodix_lensDecimals : Nat := 18
inductive CustodixLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
