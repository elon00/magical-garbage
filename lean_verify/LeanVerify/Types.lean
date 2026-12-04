-- Grounded in magical-garbage (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, GOVERNANCE/master_guardian.py)
namespace LeanVerify
def magical_garbageUnitCostWei : Nat := 100000
def magical_garbageMaxCap : Nat := 10000
def magical_garbageDecimals : Nat := 18
inductive MagicalGarbageErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
