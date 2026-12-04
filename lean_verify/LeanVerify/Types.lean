-- Grounded in escrowx (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def escrowxUnitCostWei : Nat := 100000
def escrowxMaxCap : Nat := 10000
def escrowxDecimals : Nat := 18
inductive EscrowxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
