import LeanVerify.Transitions
namespace LeanVerify
def oceanSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= oceanMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
