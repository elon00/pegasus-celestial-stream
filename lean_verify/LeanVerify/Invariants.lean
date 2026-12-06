import LeanVerify.Transitions
namespace LeanVerify
def pegasus_celestial_streamSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= pegasus_celestial_streamMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
