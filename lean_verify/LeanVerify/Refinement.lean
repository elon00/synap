import LeanVerify.Correctness
namespace LeanVerify
def synapInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (synapMint synapInit 2 (2 * synapUnitCostWei)).isSome = true := by decide
example : synapMint { synapInit with locked := 2 } 1 synapUnitCostWei = none := by decide
example : synapAcceptOwner synapInit 0 = none := by decide
end LeanVerify
