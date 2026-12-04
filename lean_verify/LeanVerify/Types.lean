-- Grounded in gearr (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def gearrUnitCostWei : Nat := 1
def gearrMaxCap : Nat := 10000
def gearrDecimals : Nat := 9
inductive GearrErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
