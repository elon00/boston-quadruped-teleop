import LeanVerify.Transitions
namespace LeanVerify
def boston_quadruped_teleopSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= boston_quadruped_teleopMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
