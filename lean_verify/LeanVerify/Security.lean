import LeanVerify.Invariants
namespace LeanVerify
theorem slovakia_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : slovakia_sovereign_aiExecute st n c sig = none := by
  simp [slovakia_sovereign_aiExecute, hP]

theorem slovakia_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    slovakia_sovereign_aiExecute st n c false = none := by
  simp [slovakia_sovereign_aiExecute]

theorem slovakia_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : slovakia_sovereign_aiExecute st n c sig = none := by
  unfold slovakia_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
