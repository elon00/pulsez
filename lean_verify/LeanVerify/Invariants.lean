import LeanVerify.Transitions
namespace LeanVerify
def pulsezSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= pulsezMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
