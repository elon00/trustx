-- Grounded in trustx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def trustxUnitCostWei : Nat := 1
def trustxMaxCap : Nat := 10000
def trustxDecimals : Nat := 9
inductive TrustxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
