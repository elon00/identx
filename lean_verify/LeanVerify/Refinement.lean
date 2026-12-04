import LeanVerify.Correctness
namespace LeanVerify
def identxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (identxMint identxInit 2 (2 * identxUnitCostWei)).isSome = true := by decide
example : identxMint { identxInit with locked := 2 } 1 identxUnitCostWei = none := by decide
example : identxAcceptOwner identxInit 0 = none := by decide
end LeanVerify
