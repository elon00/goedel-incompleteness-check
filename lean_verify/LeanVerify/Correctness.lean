import LeanVerify.Security
namespace LeanVerify
theorem goedel_incompleteness_check_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : goedel_incompleteness_checkMint st amt val = some st') :
    st'.totalSupply <= goedel_incompleteness_checkMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold goedel_incompleteness_checkMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem goedel_incompleteness_check_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : goedel_incompleteness_checkMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold goedel_incompleteness_checkMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
