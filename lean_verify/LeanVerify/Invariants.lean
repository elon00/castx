import LeanVerify.Transitions
namespace LeanVerify
def castxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= castxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
