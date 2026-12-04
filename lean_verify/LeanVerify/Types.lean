-- Grounded in snarkx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def snarkxUnitCostWei : Nat := 1
def snarkxMaxCap : Nat := 10000
def snarkxDecimals : Nat := 9
inductive SnarkxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
