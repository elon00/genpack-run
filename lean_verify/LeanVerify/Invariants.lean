import LeanVerify.Transitions
namespace LeanVerify
def genpack_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= genpack_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
