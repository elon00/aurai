-- Grounded in aurai (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def auraiUnitCostWei : Nat := 1
def auraiMaxCap : Nat := 10000
def auraiDecimals : Nat := 9
inductive AuraiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
