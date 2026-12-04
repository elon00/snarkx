import LeanVerify.Transitions
namespace LeanVerify
def snarkxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= snarkxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
