import LeanVerify.Invariants
namespace LeanVerify
theorem magical_garbage_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : magical_garbageMint st amt val = none := by
  simp [magical_garbageMint, hLock]

theorem magical_garbage_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * magical_garbageUnitCostWei) : magical_garbageMint st amt val = none := by
  unfold magical_garbageMint
  simp [Nat.not_le_of_lt hUnder]

theorem magical_garbage_zero_owner_rejected (st : ContractState) :
    magical_garbageAcceptOwner st 0 = none := by
  simp [magical_garbageAcceptOwner]
end LeanVerify
