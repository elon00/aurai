import LeanVerify.Transitions
namespace LeanVerify
def auraiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= auraiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
