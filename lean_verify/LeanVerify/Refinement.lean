import LeanVerify.Correctness
namespace LeanVerify
def ukraine_sovereign_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (ukraine_sovereign_aiExecute ukraine_sovereign_aiInitNode 101 5 true).isSome = true := by decide
example : ukraine_sovereign_aiExecute ukraine_sovereign_aiInitNode 101 5 false = none := by decide
example : ukraine_sovereign_aiExecute { ukraine_sovereign_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
