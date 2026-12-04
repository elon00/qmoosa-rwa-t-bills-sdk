import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_rwa_t_bills_sdk_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_rwa_t_bills_sdkMint st amt val = none := by
  simp [qmoosa_rwa_t_bills_sdkMint, hLock]

theorem qmoosa_rwa_t_bills_sdk_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_rwa_t_bills_sdkUnitCostWei) : qmoosa_rwa_t_bills_sdkMint st amt val = none := by
  unfold qmoosa_rwa_t_bills_sdkMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_rwa_t_bills_sdk_zero_owner_rejected (st : ContractState) :
    qmoosa_rwa_t_bills_sdkAcceptOwner st 0 = none := by
  simp [qmoosa_rwa_t_bills_sdkAcceptOwner]
end LeanVerify
