import LeanVerify.Transitions
namespace LeanVerify
def compndSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= compndMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
