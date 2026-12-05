import LeanVerify.Security
namespace LeanVerify
theorem custodix_lens_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : custodix_lensMint st amt val = some st') :
    st'.totalSupply <= custodix_lensMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold custodix_lensMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem custodix_lens_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : custodix_lensMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold custodix_lensMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
