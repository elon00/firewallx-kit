import LeanVerify.Transitions
namespace LeanVerify
def firewallx_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= firewallx_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
