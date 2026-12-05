-- Grounded in stablex (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def stablexUnitCostWei : Nat := 1
def stablexMaxCap : Nat := 10000
def stablexDecimals : Nat := 9
inductive StablexErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
