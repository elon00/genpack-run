import LeanVerify.Invariants
namespace LeanVerify
theorem genpack_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : genpack_runMint st amt val = none := by
  simp [genpack_runMint, hLock]

theorem genpack_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * genpack_runUnitCostWei) : genpack_runMint st amt val = none := by
  unfold genpack_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem genpack_run_zero_owner_rejected (st : ContractState) :
    genpack_runAcceptOwner st 0 = none := by
  simp [genpack_runAcceptOwner]
end LeanVerify
