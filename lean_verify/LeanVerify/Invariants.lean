import LeanVerify.Transitions
namespace LeanVerify
def krypton_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= krypton_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
