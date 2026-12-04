import LeanVerify.Correctness
namespace LeanVerify
def castxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (castxMint castxInit 2 (2 * castxUnitCostWei)).isSome = true := by decide
example : castxMint { castxInit with locked := 2 } 1 castxUnitCostWei = none := by decide
example : castxAcceptOwner castxInit 0 = none := by decide
end LeanVerify
