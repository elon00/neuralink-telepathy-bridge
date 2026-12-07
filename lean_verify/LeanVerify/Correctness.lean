import LeanVerify.Security
namespace LeanVerify
theorem neuralink_telepathy_bridge_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : neuralink_telepathy_bridgeMint st amt val = some st') :
    st'.totalSupply <= neuralink_telepathy_bridgeMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold neuralink_telepathy_bridgeMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem neuralink_telepathy_bridge_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : neuralink_telepathy_bridgeMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold neuralink_telepathy_bridgeMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
