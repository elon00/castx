-- Grounded in castx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def castxUnitCostWei : Nat := 1
def castxMaxCap : Nat := 10000
def castxDecimals : Nat := 9
inductive CastxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
