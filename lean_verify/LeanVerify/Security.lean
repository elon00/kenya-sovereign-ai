import LeanVerify.Invariants
namespace LeanVerify
theorem kenya_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : kenya_sovereign_aiExecute st n c sig = none := by
  simp [kenya_sovereign_aiExecute, hP]

theorem kenya_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    kenya_sovereign_aiExecute st n c false = none := by
  simp [kenya_sovereign_aiExecute]

theorem kenya_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : kenya_sovereign_aiExecute st n c sig = none := by
  unfold kenya_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
