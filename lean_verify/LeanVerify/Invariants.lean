import LeanVerify.Transitions
namespace LeanVerify
def multinetSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= multinetMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
