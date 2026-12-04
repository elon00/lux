import LeanVerify.Correctness
namespace LeanVerify
def luxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (luxMint luxInit 2 (2 * luxUnitCostWei)).isSome = true := by decide
example : luxMint { luxInit with locked := 2 } 1 luxUnitCostWei = none := by decide
example : luxAcceptOwner luxInit 0 = none := by decide
end LeanVerify
