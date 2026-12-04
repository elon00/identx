-- Grounded in identx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def identxUnitCostWei : Nat := 1
def identxMaxCap : Nat := 10000
def identxDecimals : Nat := 9
inductive IdentxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
