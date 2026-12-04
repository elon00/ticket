-- Grounded in ticket (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def ticketUnitCostWei : Nat := 1
def ticketMaxCap : Nat := 10000
def ticketDecimals : Nat := 9
inductive TicketErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
