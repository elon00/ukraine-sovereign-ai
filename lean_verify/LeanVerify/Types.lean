-- Grounded in ukraine-sovereign-ai (scripts/rea_inspector.py, scripts/rsi_engine.py, src/conway_consensus.py, src/pqc_layer.py)
namespace LeanVerify
def ukraine_sovereign_aiQuotaCap : Nat := 10000
def ukraine_sovereign_aiEpochUnit : Nat := 100000
inductive UkraineSovereignAiStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
