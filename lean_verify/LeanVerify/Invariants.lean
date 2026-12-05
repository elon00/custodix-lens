import LeanVerify.Transitions
namespace LeanVerify
def custodix_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= custodix_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
