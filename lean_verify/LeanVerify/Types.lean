-- Grounded in darkpool (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def darkpoolUnitCostWei : Nat := 100000
def darkpoolMaxCap : Nat := 10000
def darkpoolDecimals : Nat := 18
inductive DarkpoolErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
