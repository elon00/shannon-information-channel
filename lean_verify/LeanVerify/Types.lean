-- Grounded in shannon-information-channel (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def shannon_information_channelUnitCostWei : Nat := 100000
def shannon_information_channelMaxCap : Nat := 10000
def shannon_information_channelDecimals : Nat := 18
inductive ShannonInformationChannelErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
