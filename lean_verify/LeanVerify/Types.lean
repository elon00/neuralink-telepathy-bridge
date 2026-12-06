-- Grounded in neuralink-telepathy-bridge (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def neuralink_telepathy_bridgeUnitCostWei : Nat := 100000
def neuralink_telepathy_bridgeMaxCap : Nat := 10000
def neuralink_telepathy_bridgeDecimals : Nat := 18
inductive NeuralinkTelepathyBridgeErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
