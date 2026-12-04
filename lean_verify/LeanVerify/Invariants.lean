import LeanVerify.Transitions
namespace LeanVerify
def blastxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= blastxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
