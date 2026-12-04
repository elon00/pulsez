import LeanVerify.Correctness
namespace LeanVerify
def pulsezInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (pulsezMint pulsezInit 2 (2 * pulsezUnitCostWei)).isSome = true := by decide
example : pulsezMint { pulsezInit with locked := 2 } 1 pulsezUnitCostWei = none := by decide
example : pulsezAcceptOwner pulsezInit 0 = none := by decide
end LeanVerify
