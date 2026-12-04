import LeanVerify.Correctness
namespace LeanVerify
def ticketInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (ticketMint ticketInit 2 (2 * ticketUnitCostWei)).isSome = true := by decide
example : ticketMint { ticketInit with locked := 2 } 1 ticketUnitCostWei = none := by decide
example : ticketAcceptOwner ticketInit 0 = none := by decide
end LeanVerify
