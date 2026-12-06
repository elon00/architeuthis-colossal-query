import LeanVerify.Correctness
namespace LeanVerify
def architeuthis_colossal_queryInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (architeuthis_colossal_queryMint architeuthis_colossal_queryInit 2 (2 * architeuthis_colossal_queryUnitCostWei)).isSome = true := by decide
example : architeuthis_colossal_queryMint { architeuthis_colossal_queryInit with locked := 2 } 1 architeuthis_colossal_queryUnitCostWei = none := by decide
example : architeuthis_colossal_queryAcceptOwner architeuthis_colossal_queryInit 0 = none := by decide
end LeanVerify
