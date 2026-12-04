import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_rwa_t_bills_sdkInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_rwa_t_bills_sdkMint qmoosa_rwa_t_bills_sdkInit 2 (2 * qmoosa_rwa_t_bills_sdkUnitCostWei)).isSome = true := by decide
example : qmoosa_rwa_t_bills_sdkMint { qmoosa_rwa_t_bills_sdkInit with locked := 2 } 1 qmoosa_rwa_t_bills_sdkUnitCostWei = none := by decide
example : qmoosa_rwa_t_bills_sdkAcceptOwner qmoosa_rwa_t_bills_sdkInit 0 = none := by decide
end LeanVerify
