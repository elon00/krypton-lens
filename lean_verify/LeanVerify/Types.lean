-- Grounded in krypton-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def krypton_lensUnitCostWei : Nat := 100000
def krypton_lensMaxCap : Nat := 10000
def krypton_lensDecimals : Nat := 18
inductive KryptonLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
