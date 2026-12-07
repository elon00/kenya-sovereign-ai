import LeanVerify.Transitions
namespace LeanVerify
def kenya_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= kenya_sovereign_aiQuotaCap
end LeanVerify
