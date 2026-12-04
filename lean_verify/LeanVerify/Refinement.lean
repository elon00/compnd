import LeanVerify.Correctness
namespace LeanVerify
def compndInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (compndMint compndInit 2 (2 * compndUnitCostWei)).isSome = true := by decide
example : compndMint { compndInit with locked := 2 } 1 compndUnitCostWei = none := by decide
example : compndAcceptOwner compndInit 0 = none := by decide
end LeanVerify
