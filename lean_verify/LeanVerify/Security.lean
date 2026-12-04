import LeanVerify.Invariants
namespace LeanVerify
theorem darkpool_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : darkpoolMint st amt val = none := by
  simp [darkpoolMint, hLock]

theorem darkpool_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * darkpoolUnitCostWei) : darkpoolMint st amt val = none := by
  unfold darkpoolMint
  simp [Nat.not_le_of_lt hUnder]

theorem darkpool_zero_owner_rejected (st : ContractState) :
    darkpoolAcceptOwner st 0 = none := by
  simp [darkpoolAcceptOwner]
end LeanVerify
