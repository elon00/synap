-- Grounded in synap (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def synapUnitCostWei : Nat := 1
def synapMaxCap : Nat := 10000
def synapDecimals : Nat := 9
inductive SynapErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
