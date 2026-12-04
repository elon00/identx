import LeanVerify.Transitions
namespace LeanVerify
def identxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= identxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
