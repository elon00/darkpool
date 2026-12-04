import LeanVerify.Transitions
namespace LeanVerify
def darkpoolSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= darkpoolMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
