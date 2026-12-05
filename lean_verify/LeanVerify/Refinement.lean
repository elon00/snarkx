import LeanVerify.Correctness
namespace LeanVerify
def snarkxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (snarkxMint snarkxInit 2 (2 * snarkxUnitCostWei)).isSome = true := by decide
example : snarkxMint { snarkxInit with locked := 2 } 1 snarkxUnitCostWei = none := by decide
example : snarkxAcceptOwner snarkxInit 0 = none := by decide
end LeanVerify
