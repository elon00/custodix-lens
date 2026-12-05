import LeanVerify.Correctness
namespace LeanVerify
def custodix_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (custodix_lensMint custodix_lensInit 2 (2 * custodix_lensUnitCostWei)).isSome = true := by decide
example : custodix_lensMint { custodix_lensInit with locked := 2 } 1 custodix_lensUnitCostWei = none := by decide
example : custodix_lensAcceptOwner custodix_lensInit 0 = none := by decide
end LeanVerify
