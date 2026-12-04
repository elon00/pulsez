-- Grounded in pulsez (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def pulsezUnitCostWei : Nat := 1
def pulsezMaxCap : Nat := 10000
def pulsezDecimals : Nat := 9
inductive PulsezErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
