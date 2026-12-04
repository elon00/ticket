import LeanVerify.Invariants
namespace LeanVerify
theorem ticket_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : ticketMint st amt val = none := by
  simp [ticketMint, hLock]

theorem ticket_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * ticketUnitCostWei) : ticketMint st amt val = none := by
  unfold ticketMint
  simp [Nat.not_le_of_lt hUnder]

theorem ticket_zero_owner_rejected (st : ContractState) :
    ticketAcceptOwner st 0 = none := by
  simp [ticketAcceptOwner]
end LeanVerify
