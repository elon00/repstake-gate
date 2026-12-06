-- Grounded in repstake-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def repstake_gateUnitCostWei : Nat := 100000
def repstake_gateMaxCap : Nat := 10000
def repstake_gateDecimals : Nat := 18
inductive RepstakeGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
