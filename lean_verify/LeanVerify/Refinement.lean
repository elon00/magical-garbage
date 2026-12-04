import LeanVerify.Correctness
namespace LeanVerify
def magical_garbageInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (magical_garbageMint magical_garbageInit 2 (2 * magical_garbageUnitCostWei)).isSome = true := by decide
example : magical_garbageMint { magical_garbageInit with locked := 2 } 1 magical_garbageUnitCostWei = none := by decide
example : magical_garbageAcceptOwner magical_garbageInit 0 = none := by decide
end LeanVerify
