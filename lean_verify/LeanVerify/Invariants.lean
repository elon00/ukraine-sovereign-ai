import LeanVerify.Transitions
namespace LeanVerify
def ukraine_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= ukraine_sovereign_aiQuotaCap
end LeanVerify
