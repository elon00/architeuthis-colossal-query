-- Grounded in architeuthis-colossal-query (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def architeuthis_colossal_queryUnitCostWei : Nat := 100000
def architeuthis_colossal_queryMaxCap : Nat := 10000
def architeuthis_colossal_queryDecimals : Nat := 18
inductive ArchiteuthisColossalQueryErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
