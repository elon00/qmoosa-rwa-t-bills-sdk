import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_rwa_t_bills_sdkSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_rwa_t_bills_sdkMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
