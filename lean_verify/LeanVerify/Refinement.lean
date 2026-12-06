import LeanVerify.Correctness
namespace LeanVerify
def pandora_sandbox_jailInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (pandora_sandbox_jailMint pandora_sandbox_jailInit 2 (2 * pandora_sandbox_jailUnitCostWei)).isSome = true := by decide
example : pandora_sandbox_jailMint { pandora_sandbox_jailInit with locked := 2 } 1 pandora_sandbox_jailUnitCostWei = none := by decide
example : pandora_sandbox_jailAcceptOwner pandora_sandbox_jailInit 0 = none := by decide
end LeanVerify
