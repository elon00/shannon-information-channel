import LeanVerify.Transitions
namespace LeanVerify
def shannon_information_channelSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= shannon_information_channelMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
