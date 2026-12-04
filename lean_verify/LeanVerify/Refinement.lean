import LeanVerify.Correctness
namespace LeanVerify
def oceanInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (oceanMint oceanInit 2 (2 * oceanUnitCostWei)).isSome = true := by decide
example : oceanMint { oceanInit with locked := 2 } 1 oceanUnitCostWei = none := by decide
example : oceanAcceptOwner oceanInit 0 = none := by decide
end LeanVerify
