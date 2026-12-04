-- Grounded in multinet (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def multinetUnitCostWei : Nat := 100000
def multinetMaxCap : Nat := 10000
def multinetDecimals : Nat := 18
inductive MultinetErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
