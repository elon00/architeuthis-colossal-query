import LeanVerify.Security
namespace LeanVerify
theorem architeuthis_colossal_query_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : architeuthis_colossal_queryMint st amt val = some st') :
    st'.totalSupply <= architeuthis_colossal_queryMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold architeuthis_colossal_queryMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem architeuthis_colossal_query_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : architeuthis_colossal_queryMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold architeuthis_colossal_queryMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
