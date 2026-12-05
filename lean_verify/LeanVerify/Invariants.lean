import LeanVerify.Transitions
namespace LeanVerify
def tbillxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= tbillxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
