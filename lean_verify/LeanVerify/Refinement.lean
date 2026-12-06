import LeanVerify.Correctness
namespace LeanVerify
def shannon_information_channelInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (shannon_information_channelMint shannon_information_channelInit 2 (2 * shannon_information_channelUnitCostWei)).isSome = true := by decide
example : shannon_information_channelMint { shannon_information_channelInit with locked := 2 } 1 shannon_information_channelUnitCostWei = none := by decide
example : shannon_information_channelAcceptOwner shannon_information_channelInit 0 = none := by decide
end LeanVerify
