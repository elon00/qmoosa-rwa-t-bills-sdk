-- Grounded in qmoosa-rwa-t-bills-sdk (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def qmoosa_rwa_t_bills_sdkUnitCostWei : Nat := 100000
def qmoosa_rwa_t_bills_sdkMaxCap : Nat := 10000
def qmoosa_rwa_t_bills_sdkDecimals : Nat := 18
inductive QmoosaRwaTBillsSdkErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
