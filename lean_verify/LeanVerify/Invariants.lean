import LeanVerify.Transitions
namespace LeanVerify
def pandora_sandbox_jailSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= pandora_sandbox_jailMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
