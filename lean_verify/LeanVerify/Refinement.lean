import LeanVerify.Correctness
namespace LeanVerify
def gearrInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (gearrMint gearrInit 2 (2 * gearrUnitCostWei)).isSome = true := by decide
example : gearrMint { gearrInit with locked := 2 } 1 gearrUnitCostWei = none := by decide
example : gearrAcceptOwner gearrInit 0 = none := by decide
end LeanVerify
