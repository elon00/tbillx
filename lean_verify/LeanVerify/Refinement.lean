import LeanVerify.Correctness
namespace LeanVerify
def tbillxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (tbillxMint tbillxInit 2 (2 * tbillxUnitCostWei)).isSome = true := by decide
example : tbillxMint { tbillxInit with locked := 2 } 1 tbillxUnitCostWei = none := by decide
example : tbillxAcceptOwner tbillxInit 0 = none := by decide
end LeanVerify
