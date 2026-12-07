-- Grounded in pegasus-celestial-stream (contracts/QmoosaLaunchpadToken.sol, src/qmoosa_core/agentic_chatbots.py, src/qmoosa_core/conway.py, src/qmoosa_core/multiwallet_qr.py)
namespace LeanVerify
def pegasus_celestial_streamUnitCostWei : Nat := 100000
def pegasus_celestial_streamMaxCap : Nat := 10000
def pegasus_celestial_streamDecimals : Nat := 18
inductive PegasusCelestialStreamErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
