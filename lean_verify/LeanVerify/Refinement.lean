import LeanVerify.Correctness
namespace LeanVerify
def trustxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (trustxMint trustxInit 2 (2 * trustxUnitCostWei)).isSome = true := by decide
example : trustxMint { trustxInit with locked := 2 } 1 trustxUnitCostWei = none := by decide
example : trustxAcceptOwner trustxInit 0 = none := by decide
end LeanVerify
