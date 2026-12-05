import LeanVerify.Transitions
namespace LeanVerify
def hashkey_insurance_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= hashkey_insurance_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
