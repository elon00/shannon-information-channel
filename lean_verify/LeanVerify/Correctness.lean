import LeanVerify.Security
namespace LeanVerify
theorem shannon_information_channel_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : shannon_information_channelMint st amt val = some st') :
    st'.totalSupply <= shannon_information_channelMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold shannon_information_channelMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem shannon_information_channel_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : shannon_information_channelMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold shannon_information_channelMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
