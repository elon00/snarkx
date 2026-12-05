import LeanVerify.Invariants
namespace LeanVerify
theorem snarkx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : snarkxMint st amt val = none := by
  simp [snarkxMint, hLock]

theorem snarkx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * snarkxUnitCostWei) : snarkxMint st amt val = none := by
  unfold snarkxMint
  simp [Nat.not_le_of_lt hUnder]

theorem snarkx_zero_owner_rejected (st : ContractState) :
    snarkxAcceptOwner st 0 = none := by
  simp [snarkxAcceptOwner]
end LeanVerify
