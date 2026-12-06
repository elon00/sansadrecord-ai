-- Grounded in sansadrecord-ai (src/lib.rs, scripts/rea_inspector.py, scripts/rsi_engine.py, services/__init__.py)
namespace LeanVerify
def sansadrecord_aiQuotaCap : Nat := 10000
def sansadrecord_aiEpochUnit : Nat := 100000
inductive SansadrecordAiStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
