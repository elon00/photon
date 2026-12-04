import LeanVerify.Transitions
namespace LeanVerify
def photonSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= photonMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
