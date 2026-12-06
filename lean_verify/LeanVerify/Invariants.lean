import LeanVerify.Transitions
namespace LeanVerify
def repstake_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= repstake_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
