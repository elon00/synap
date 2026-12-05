import LeanVerify.Transitions
namespace LeanVerify
def synapSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= synapMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
