import LeanVerify.Transitions
namespace LeanVerify
def ambedkar_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= ambedkar_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
