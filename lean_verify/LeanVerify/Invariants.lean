import LeanVerify.Transitions
namespace LeanVerify
def magical_garbageSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= magical_garbageMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
