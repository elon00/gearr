import LeanVerify.Transitions
namespace LeanVerify
def gearrSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= gearrMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
