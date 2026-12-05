import LeanVerify.Transitions
namespace LeanVerify
def cryptopkg_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= cryptopkg_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
