import LeanVerify.Transitions
namespace LeanVerify
def goedel_incompleteness_checkSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= goedel_incompleteness_checkMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
