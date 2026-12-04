-- Grounded in photon (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def photonUnitCostWei : Nat := 1
def photonMaxCap : Nat := 10000
def photonDecimals : Nat := 9
inductive PhotonErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
