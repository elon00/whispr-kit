import LeanVerify.Correctness
namespace LeanVerify
def whispr_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (whispr_kitMint whispr_kitInit 2 (2 * whispr_kitUnitCostWei)).isSome = true := by decide
example : whispr_kitMint { whispr_kitInit with locked := 2 } 1 whispr_kitUnitCostWei = none := by decide
example : whispr_kitAcceptOwner whispr_kitInit 0 = none := by decide
end LeanVerify
