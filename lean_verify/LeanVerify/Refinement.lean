import LeanVerify.Correctness
namespace LeanVerify
def krypton_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (krypton_lensMint krypton_lensInit 2 (2 * krypton_lensUnitCostWei)).isSome = true := by decide
example : krypton_lensMint { krypton_lensInit with locked := 2 } 1 krypton_lensUnitCostWei = none := by decide
example : krypton_lensAcceptOwner krypton_lensInit 0 = none := by decide
end LeanVerify
