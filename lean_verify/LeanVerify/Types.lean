-- Grounded in blastx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def blastxUnitCostWei : Nat := 1
def blastxMaxCap : Nat := 10000
def blastxDecimals : Nat := 9
inductive BlastxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
