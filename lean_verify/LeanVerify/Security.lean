import LeanVerify.Invariants
namespace LeanVerify
theorem pulsez_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : pulsezMint st amt val = none := by
  simp [pulsezMint, hLock]

theorem pulsez_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * pulsezUnitCostWei) : pulsezMint st amt val = none := by
  unfold pulsezMint
  simp [Nat.not_le_of_lt hUnder]

theorem pulsez_zero_owner_rejected (st : ContractState) :
    pulsezAcceptOwner st 0 = none := by
  simp [pulsezAcceptOwner]
end LeanVerify
