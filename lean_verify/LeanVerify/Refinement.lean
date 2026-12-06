import LeanVerify.Correctness
namespace LeanVerify
def neuralink_telepathy_bridgeInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (neuralink_telepathy_bridgeMint neuralink_telepathy_bridgeInit 2 (2 * neuralink_telepathy_bridgeUnitCostWei)).isSome = true := by decide
example : neuralink_telepathy_bridgeMint { neuralink_telepathy_bridgeInit with locked := 2 } 1 neuralink_telepathy_bridgeUnitCostWei = none := by decide
example : neuralink_telepathy_bridgeAcceptOwner neuralink_telepathy_bridgeInit 0 = none := by decide
end LeanVerify
