import LeanVerify.Correctness
namespace LeanVerify
def photonInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (photonMint photonInit 2 (2 * photonUnitCostWei)).isSome = true := by decide
example : photonMint { photonInit with locked := 2 } 1 photonUnitCostWei = none := by decide
example : photonAcceptOwner photonInit 0 = none := by decide
end LeanVerify
