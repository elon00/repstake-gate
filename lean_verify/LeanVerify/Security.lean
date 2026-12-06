import LeanVerify.Invariants
namespace LeanVerify
theorem repstake_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : repstake_gateMint st amt val = none := by
  simp [repstake_gateMint, hLock]

theorem repstake_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * repstake_gateUnitCostWei) : repstake_gateMint st amt val = none := by
  unfold repstake_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem repstake_gate_zero_owner_rejected (st : ContractState) :
    repstake_gateAcceptOwner st 0 = none := by
  simp [repstake_gateAcceptOwner]
end LeanVerify
