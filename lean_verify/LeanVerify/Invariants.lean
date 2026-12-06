import LeanVerify.Transitions
namespace LeanVerify
def sansadrecord_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= sansadrecord_aiQuotaCap
end LeanVerify
