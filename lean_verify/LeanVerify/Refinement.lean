import LeanVerify.Correctness
namespace LeanVerify
def auraiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (auraiMint auraiInit 2 (2 * auraiUnitCostWei)).isSome = true := by decide
example : auraiMint { auraiInit with locked := 2 } 1 auraiUnitCostWei = none := by decide
example : auraiAcceptOwner auraiInit 0 = none := by decide
end LeanVerify
