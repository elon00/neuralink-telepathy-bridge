import LeanVerify.Invariants
namespace LeanVerify
theorem neuralink_telepathy_bridge_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : neuralink_telepathy_bridgeMint st amt val = none := by
  simp [neuralink_telepathy_bridgeMint, hLock]

theorem neuralink_telepathy_bridge_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * neuralink_telepathy_bridgeUnitCostWei) : neuralink_telepathy_bridgeMint st amt val = none := by
  unfold neuralink_telepathy_bridgeMint
  simp [Nat.not_le_of_lt hUnder]

theorem neuralink_telepathy_bridge_zero_owner_rejected (st : ContractState) :
    neuralink_telepathy_bridgeAcceptOwner st 0 = none := by
  simp [neuralink_telepathy_bridgeAcceptOwner]
end LeanVerify
