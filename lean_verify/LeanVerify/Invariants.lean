import LeanVerify.Transitions
namespace LeanVerify
def neuralink_telepathy_bridgeSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= neuralink_telepathy_bridgeMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
