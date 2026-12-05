import LeanVerify.Invariants
namespace LeanVerify
theorem trustx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : trustxMint st amt val = none := by
  simp [trustxMint, hLock]

theorem trustx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * trustxUnitCostWei) : trustxMint st amt val = none := by
  unfold trustxMint
  simp [Nat.not_le_of_lt hUnder]

theorem trustx_zero_owner_rejected (st : ContractState) :
    trustxAcceptOwner st 0 = none := by
  simp [trustxAcceptOwner]
end LeanVerify
