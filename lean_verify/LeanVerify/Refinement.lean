import LeanVerify.Correctness
namespace LeanVerify
def escrowxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (escrowxMint escrowxInit 2 (2 * escrowxUnitCostWei)).isSome = true := by decide
example : escrowxMint { escrowxInit with locked := 2 } 1 escrowxUnitCostWei = none := by decide
example : escrowxAcceptOwner escrowxInit 0 = none := by decide
end LeanVerify
