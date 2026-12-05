-- Grounded in don-bosco-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def don_bosco_aiUnitCostWei : Nat := 1
def don_bosco_aiMaxCap : Nat := 10000
def don_bosco_aiDecimals : Nat := 9
inductive DonBoscoAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
