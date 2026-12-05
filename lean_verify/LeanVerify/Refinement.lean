import LeanVerify.Correctness
namespace LeanVerify
def don_bosco_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (don_bosco_aiMint don_bosco_aiInit 2 (2 * don_bosco_aiUnitCostWei)).isSome = true := by decide
example : don_bosco_aiMint { don_bosco_aiInit with locked := 2 } 1 don_bosco_aiUnitCostWei = none := by decide
example : don_bosco_aiAcceptOwner don_bosco_aiInit 0 = none := by decide
end LeanVerify
