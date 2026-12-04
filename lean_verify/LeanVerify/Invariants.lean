import LeanVerify.Transitions
namespace LeanVerify
def luxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= luxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
