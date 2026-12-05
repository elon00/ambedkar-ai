-- Grounded in ambedkar-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def ambedkar_aiUnitCostWei : Nat := 1
def ambedkar_aiMaxCap : Nat := 10000
def ambedkar_aiDecimals : Nat := 9
inductive AmbedkarAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
