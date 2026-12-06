import LeanVerify.Invariants
namespace LeanVerify
theorem shannon_information_channel_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : shannon_information_channelMint st amt val = none := by
  simp [shannon_information_channelMint, hLock]

theorem shannon_information_channel_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * shannon_information_channelUnitCostWei) : shannon_information_channelMint st amt val = none := by
  unfold shannon_information_channelMint
  simp [Nat.not_le_of_lt hUnder]

theorem shannon_information_channel_zero_owner_rejected (st : ContractState) :
    shannon_information_channelAcceptOwner st 0 = none := by
  simp [shannon_information_channelAcceptOwner]
end LeanVerify
