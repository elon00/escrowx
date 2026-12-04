import LeanVerify.Transitions
namespace LeanVerify
def escrowxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= escrowxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
