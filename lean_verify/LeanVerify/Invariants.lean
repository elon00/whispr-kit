import LeanVerify.Transitions
namespace LeanVerify
def whispr_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= whispr_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
