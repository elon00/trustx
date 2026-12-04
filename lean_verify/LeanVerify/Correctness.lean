import LeanVerify.Security
namespace LeanVerify
theorem trustx_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : trustxMint st amt val = some st') :
    st'.totalSupply <= trustxMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold trustxMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem trustx_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : trustxMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold trustxMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
