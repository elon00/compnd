-- Grounded in compnd (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def compndUnitCostWei : Nat := 1
def compndMaxCap : Nat := 10000
def compndDecimals : Nat := 9
inductive CompndErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
