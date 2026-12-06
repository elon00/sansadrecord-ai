import LeanVerify.Invariants
namespace LeanVerify
theorem sansadrecord_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : sansadrecord_aiExecute st n c sig = none := by
  simp [sansadrecord_aiExecute, hP]

theorem sansadrecord_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    sansadrecord_aiExecute st n c false = none := by
  simp [sansadrecord_aiExecute]

theorem sansadrecord_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : sansadrecord_aiExecute st n c sig = none := by
  unfold sansadrecord_aiExecute
  rw [hSeen]
  simp
end LeanVerify
