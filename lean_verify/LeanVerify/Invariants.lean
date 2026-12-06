import LeanVerify.Transitions
namespace LeanVerify
def architeuthis_colossal_querySupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= architeuthis_colossal_queryMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
