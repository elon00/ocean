-- Grounded in ocean (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def oceanUnitCostWei : Nat := 1
def oceanMaxCap : Nat := 10000
def oceanDecimals : Nat := 9
inductive OceanErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
