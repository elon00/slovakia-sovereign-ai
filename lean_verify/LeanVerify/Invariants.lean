import LeanVerify.Transitions
namespace LeanVerify
def slovakia_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= slovakia_sovereign_aiQuotaCap
end LeanVerify
