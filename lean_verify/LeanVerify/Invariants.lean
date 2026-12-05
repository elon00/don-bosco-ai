import LeanVerify.Transitions
namespace LeanVerify
def don_bosco_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= don_bosco_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
