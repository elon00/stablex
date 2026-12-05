import LeanVerify.Transitions
namespace LeanVerify
def stablexSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= stablexMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
