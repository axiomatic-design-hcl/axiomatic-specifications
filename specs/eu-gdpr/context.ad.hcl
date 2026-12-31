assumption "in_scope_processing" {
  statement = "The target system processes personal data wholly or partly by automated means, or in a filing system, within the material and territorial scope of Articles 2 and 3."
  status    = "to_validate"
  origin    = "source"
  cites     = source.gdpr_2016_679
}

assumption "member_state_derogations_pending" {
  statement = "Member State specific derogations (including child consent age between 13 and 16 under Article 8(1), employment rules under Article 88, and archiving/research rules under Article 89) must be confirmed for each concrete deployment."
  status    = "to_validate"
  origin    = "source"
  cites     = source.gdpr_2016_679
}

assumption "no_active_security_incident" {
  statement = "Rights fulfillment operations run during normal operation without an active breach degrading data integrity or availability."
  status    = "assumed"
  origin    = "inferred"
}

context "normal_processing" {
  description = "Routine in-scope personal data processing by a controller or processor, excluding active breach incidents."
  assumes = [
    assumption.in_scope_processing,
    assumption.member_state_derogations_pending,
    assumption.no_active_security_incident,
  ]
  excludes = [context.breach_incident]
  workload = workload.general_processing
  origin   = "proposed"
}

context "breach_incident" {
  description = "Active or suspected personal data breach requiring Article 32 containment, Article 33 supervisory authority assessment, and Article 34 data subject assessment."
  assumes     = [assumption.in_scope_processing]
  excludes    = [context.normal_processing]
  workload    = workload.general_processing
  origin      = "source"
  cites       = source.gdpr_2016_679
}

workload "general_processing" {
  description = "General regulated processing of personal data without deployment-specific traffic volume. Concrete systems must specialize throughput, data subject count, and retention durations."
  ranges = {
    child_consent_age_years = { min = 13, max = 16, unit = "years" }
  }
  origin = "source"
  cites  = source.gdpr_2016_679
}
