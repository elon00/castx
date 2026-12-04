import LeanVerify.Invariants
namespace LeanVerify
theorem castx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : castxMint st amt val = none := by
  simp [castxMint, hLock]

theorem castx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * castxUnitCostWei) : castxMint st amt val = none := by
  unfold castxMint
  simp [Nat.not_le_of_lt hUnder]

theorem castx_zero_owner_rejected (st : ContractState) :
    castxAcceptOwner st 0 = none := by
  simp [castxAcceptOwner]
end LeanVerify
