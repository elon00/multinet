import LeanVerify.Correctness
namespace LeanVerify
def multinetInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (multinetMint multinetInit 2 (2 * multinetUnitCostWei)).isSome = true := by decide
example : multinetMint { multinetInit with locked := 2 } 1 multinetUnitCostWei = none := by decide
example : multinetAcceptOwner multinetInit 0 = none := by decide
end LeanVerify
