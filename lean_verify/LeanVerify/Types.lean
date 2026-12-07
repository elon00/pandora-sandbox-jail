-- Grounded in pandora-sandbox-jail (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def pandora_sandbox_jailUnitCostWei : Nat := 100000
def pandora_sandbox_jailMaxCap : Nat := 10000
def pandora_sandbox_jailDecimals : Nat := 18
inductive PandoraSandboxJailErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
