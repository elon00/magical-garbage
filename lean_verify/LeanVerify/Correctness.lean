import LeanVerify.Security
namespace LeanVerify
theorem magical_garbage_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : magical_garbageMint st amt val = some st') :
    st'.totalSupply <= magical_garbageMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold magical_garbageMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem magical_garbage_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : magical_garbageMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold magical_garbageMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
