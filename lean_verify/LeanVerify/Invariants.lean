import LeanVerify.Transitions
namespace LeanVerify
def trustxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= trustxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
