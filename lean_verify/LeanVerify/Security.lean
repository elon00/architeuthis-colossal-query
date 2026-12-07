import LeanVerify.Invariants
namespace LeanVerify
theorem architeuthis_colossal_query_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : architeuthis_colossal_queryMint st amt val = none := by
  simp [architeuthis_colossal_queryMint, hLock]

theorem architeuthis_colossal_query_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * architeuthis_colossal_queryUnitCostWei) : architeuthis_colossal_queryMint st amt val = none := by
  unfold architeuthis_colossal_queryMint
  simp [Nat.not_le_of_lt hUnder]

theorem architeuthis_colossal_query_zero_owner_rejected (st : ContractState) :
    architeuthis_colossal_queryAcceptOwner st 0 = none := by
  simp [architeuthis_colossal_queryAcceptOwner]
end LeanVerify
