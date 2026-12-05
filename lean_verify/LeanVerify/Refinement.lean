import LeanVerify.Correctness
namespace LeanVerify
def stablexInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (stablexMint stablexInit 2 (2 * stablexUnitCostWei)).isSome = true := by decide
example : stablexMint { stablexInit with locked := 2 } 1 stablexUnitCostWei = none := by decide
example : stablexAcceptOwner stablexInit 0 = none := by decide
end LeanVerify
