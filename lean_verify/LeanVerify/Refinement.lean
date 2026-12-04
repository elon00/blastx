import LeanVerify.Correctness
namespace LeanVerify
def blastxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (blastxMint blastxInit 2 (2 * blastxUnitCostWei)).isSome = true := by decide
example : blastxMint { blastxInit with locked := 2 } 1 blastxUnitCostWei = none := by decide
example : blastxAcceptOwner blastxInit 0 = none := by decide
end LeanVerify
