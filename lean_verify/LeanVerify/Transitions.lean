import LeanVerify.State
namespace LeanVerify
def neuralink_telepathy_bridgeMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * neuralink_telepathy_bridgeUnitCostWei then none
  else if st.totalSupply + amount > neuralink_telepathy_bridgeMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def neuralink_telepathy_bridgeAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
