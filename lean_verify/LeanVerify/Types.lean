-- Grounded in lux (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def luxUnitCostWei : Nat := 1
def luxMaxCap : Nat := 10000
def luxDecimals : Nat := 9
inductive LuxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
