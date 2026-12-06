import LeanVerify.Correctness
namespace LeanVerify
def sansadrecord_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (sansadrecord_aiExecute sansadrecord_aiInitNode 101 5 true).isSome = true := by decide
example : sansadrecord_aiExecute sansadrecord_aiInitNode 101 5 false = none := by decide
example : sansadrecord_aiExecute { sansadrecord_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
