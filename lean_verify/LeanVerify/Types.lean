-- Grounded in whispr-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def whispr_kitUnitCostWei : Nat := 100000
def whispr_kitMaxCap : Nat := 10000
def whispr_kitDecimals : Nat := 18
inductive WhisprKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
