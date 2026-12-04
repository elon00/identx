import LeanVerify.Invariants
namespace LeanVerify
theorem identx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : identxMint st amt val = none := by
  simp [identxMint, hLock]

theorem identx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * identxUnitCostWei) : identxMint st amt val = none := by
  unfold identxMint
  simp [Nat.not_le_of_lt hUnder]

theorem identx_zero_owner_rejected (st : ContractState) :
    identxAcceptOwner st 0 = none := by
  simp [identxAcceptOwner]
end LeanVerify
