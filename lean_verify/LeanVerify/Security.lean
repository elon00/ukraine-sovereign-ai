import LeanVerify.Invariants
namespace LeanVerify
theorem ukraine_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : ukraine_sovereign_aiExecute st n c sig = none := by
  simp [ukraine_sovereign_aiExecute, hP]

theorem ukraine_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    ukraine_sovereign_aiExecute st n c false = none := by
  simp [ukraine_sovereign_aiExecute]

theorem ukraine_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : ukraine_sovereign_aiExecute st n c sig = none := by
  unfold ukraine_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
