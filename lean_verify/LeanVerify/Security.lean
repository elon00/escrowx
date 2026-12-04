import LeanVerify.Invariants
namespace LeanVerify
theorem escrowx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : escrowxMint st amt val = none := by
  simp [escrowxMint, hLock]

theorem escrowx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * escrowxUnitCostWei) : escrowxMint st amt val = none := by
  unfold escrowxMint
  simp [Nat.not_le_of_lt hUnder]

theorem escrowx_zero_owner_rejected (st : ContractState) :
    escrowxAcceptOwner st 0 = none := by
  simp [escrowxAcceptOwner]
end LeanVerify
