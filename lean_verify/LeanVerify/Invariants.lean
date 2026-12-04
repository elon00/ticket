import LeanVerify.Transitions
namespace LeanVerify
def ticketSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= ticketMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
