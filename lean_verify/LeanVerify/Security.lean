import LeanVerify.Invariants
namespace LeanVerify
theorem blastx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : blastxMint st amt val = none := by
  simp [blastxMint, hLock]

theorem blastx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * blastxUnitCostWei) : blastxMint st amt val = none := by
  unfold blastxMint
  simp [Nat.not_le_of_lt hUnder]

theorem blastx_zero_owner_rejected (st : ContractState) :
    blastxAcceptOwner st 0 = none := by
  simp [blastxAcceptOwner]
end LeanVerify
