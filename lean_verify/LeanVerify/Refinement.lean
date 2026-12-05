import LeanVerify.Correctness
namespace LeanVerify
def genpack_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (genpack_runMint genpack_runInit 2 (2 * genpack_runUnitCostWei)).isSome = true := by decide
example : genpack_runMint { genpack_runInit with locked := 2 } 1 genpack_runUnitCostWei = none := by decide
example : genpack_runAcceptOwner genpack_runInit 0 = none := by decide
end LeanVerify
