fr "automated_decision_safeguards" {
  alias     = "FR2.1"
  parent    = dp.rights_transparency_mechanism
  statement = "Prevent decisions based solely on automated processing (including profiling) that produce legal or similarly significant effects unless an Article 22(2) exception applies and safeguards allow human intervention, expression of view, and contestation (Article 22)."
  origin    = "source"
  cites     = source.gdpr_2016_679

  criterion "human_contestation_safeguard" {
    statement      = "Qualifying solely automated decisions occur only under an Article 22(2) exception with implemented safeguards for human intervention, expressing a point of view, and contesting the decision."
    allocated_from = fr.subject_rights_fulfillment.criterion.rights_responsiveness
    origin         = "source"
    cites          = source.gdpr_2016_679
  }
}

fr "transparent_notices" {
  alias     = "FR2.2"
  parent    = dp.rights_transparency_mechanism
  statement = "Provide concise, transparent, intelligible, easily accessible information in clear and plain language covering all Article 13 and Article 14 disclosure items at collection or within statutory indirect-collection limits (Articles 5(1)(a), 12(1), 13, 14)."
  origin    = "source"
  cites     = source.gdpr_2016_679

  criterion "complete_plain_language_notice" {
    statement      = "Data subjects receive all applicable Article 13(1)-(2) or Article 14(1)-(2) disclosures, including contact details, purposes, bases, transfers, retention, rights, and automated decision logic, in clear and plain language."
    allocated_from = fr.subject_rights_fulfillment.criterion.rights_responsiveness
    origin         = "source"
    cites          = source.gdpr_2016_679
  }
}

fr "timely_request_fulfillment" {
  alias     = "FR2.3"
  parent    = dp.rights_transparency_mechanism
  statement = "Facilitate exercise of data subject rights, verify identity where reasonable doubt exists, provide Article 15 access confirmation and copies, and respond within Article 12(3) deadlines free of charge except for manifestly unfounded or excessive requests (Articles 12(2)-(6), 15)."
  origin    = "source"
  cites     = source.gdpr_2016_679

  criterion "initial_response_limit" {
    statement      = "Provide action on Article 15-22 requests without undue delay and in any event within 1 month of receipt (Article 12(3))."
    metric         = "initial_response_time"
    op             = "<="
    value          = 1
    unit           = "month"
    allocated_from = fr.subject_rights_fulfillment.criterion.rights_responsiveness
    origin         = "source"
    cites          = source.gdpr_2016_679
  }

  criterion "extension_period_limit" {
    statement      = "Complex or numerous requests may extend the initial deadline by at most 2 further months (Article 12(3))."
    metric         = "extension_duration"
    op             = "<="
    value          = 2
    unit           = "months"
    allocated_from = fr.subject_rights_fulfillment.criterion.rights_responsiveness
    origin         = "source"
    cites          = source.gdpr_2016_679
  }

  criterion "extension_or_refusal_notice_limit" {
    statement      = "Notify the data subject of any extension or reasons for not taking action within 1 month of receipt (Article 12(3)-(4))."
    metric         = "extension_or_refusal_notice_time"
    op             = "<="
    value          = 1
    unit           = "month"
    allocated_from = fr.subject_rights_fulfillment.criterion.rights_responsiveness
    origin         = "source"
    cites          = source.gdpr_2016_679
  }
}

fr "correction_erasure_restriction" {
  alias     = "FR2.4"
  parent    = dp.rights_transparency_mechanism
  statement = "Rectify inaccurate personal data, erase data when Article 17(1) grounds apply (respecting Article 17(3) exceptions), restrict processing under Article 18 conditions, and communicate those actions to downstream recipients unless impossible or disproportionate (Articles 16-19)."
  origin    = "source"
  cites     = source.gdpr_2016_679

  criterion "lifecycle_mutation_and_propagation" {
    statement      = "Valid rectification, erasure, and restriction requests execute accurately with statutory exception checks and Article 19 recipient notification."
    allocated_from = fr.subject_rights_fulfillment.criterion.rights_responsiveness
    origin         = "source"
    cites          = source.gdpr_2016_679
  }
}

fr "portability_and_objection" {
  alias     = "FR2.5"
  parent    = dp.rights_transparency_mechanism
  statement = "Provide qualifying consent- or contract-based automated data in a structured, commonly used, machine-readable format (Article 20) and honor valid objections including absolute cessation for direct marketing (Article 21)."
  origin    = "source"
  cites     = source.gdpr_2016_679

  criterion "export_and_objection_honored" {
    statement      = "Portability exports are structured, commonly used, and machine-readable without adversely affecting others, and valid objections cease contested processing (unconditionally for direct marketing)."
    allocated_from = fr.subject_rights_fulfillment.criterion.rights_responsiveness
    origin         = "source"
    cites          = source.gdpr_2016_679
  }
}

dp "automated_decision_review_gate" {
  alias          = "DP2.1"
  controls       = [fr.automated_decision_safeguards]
  responsibility = "Eligibility gate and human-review contestation policy governing solely automated decisions producing legal or similarly significant effects."
  decision       = "selected"
  origin         = "proposed"
  cites          = source.gdpr_2016_679
}

dp "layered_privacy_notice_contract" {
  alias          = "DP2.2"
  controls       = [fr.transparent_notices]
  responsibility = "Notice content contract structuring all Article 13 and Article 14 disclosure items in plain language and defining collection-time or indirect delivery triggers."
  decision       = "selected"
  origin         = "proposed"
  cites          = source.gdpr_2016_679
}

dp "request_deadline_and_access_procedure" {
  alias          = "DP2.3"
  controls       = [fr.timely_request_fulfillment]
  responsibility = "Request intake, identity-verification, fee-waiver, deadline-tracking, and Article 15 access-copy fulfillment procedure."
  decision       = "selected"
  origin         = "proposed"
  cites          = source.gdpr_2016_679
}

dp "mutation_and_recipient_notice_policy" {
  alias          = "DP2.4"
  controls       = [fr.correction_erasure_restriction]
  responsibility = "Execution rules for rectification, erasure with Article 17(3) exception checks, processing restriction, and Article 19 downstream recipient propagation."
  decision       = "selected"
  origin         = "proposed"
  cites          = source.gdpr_2016_679
}

dp "export_and_objection_policy" {
  alias          = "DP2.5"
  controls       = [fr.portability_and_objection]
  responsibility = "Export formatting and objection-evaluation rules covering Article 20 machine-readable portability and Article 21 direct-marketing opt-outs and balancing tests."
  decision       = "selected"
  origin         = "proposed"
  cites          = source.gdpr_2016_679
}

# Diagonal influences
influence {
  from             = [dp.automated_decision_review_gate]
  to               = fr.automated_decision_safeguards
  effect           = "material"
  mechanism        = "Eligibility checks and human-contestation procedures directly enforce Article 22 safeguards."
  mechanism_source = "source"
  source           = "Article 22"
  cites            = source.gdpr_2016_679
}

influence {
  from             = [dp.layered_privacy_notice_contract]
  to               = fr.transparent_notices
  effect           = "material"
  mechanism        = "The notice content contract and delivery triggers determine completeness and intelligibility under Articles 12(1), 13, and 14."
  mechanism_source = "source"
  source           = "Articles 12(1), 13, 14"
  cites            = source.gdpr_2016_679
}

influence {
  from             = [dp.request_deadline_and_access_procedure]
  to               = fr.timely_request_fulfillment
  effect           = "material"
  mechanism        = "Intake, identity verification, deadline tracking, and access export rules govern Article 12(2)-(6) and Article 15 compliance."
  mechanism_source = "source"
  source           = "Articles 12(2)-(6), 15"
  cites            = source.gdpr_2016_679
}

influence {
  from             = [dp.mutation_and_recipient_notice_policy]
  to               = fr.correction_erasure_restriction
  effect           = "material"
  mechanism        = "Mutation, exception, and recipient-notification rules directly satisfy Articles 16-19."
  mechanism_source = "source"
  source           = "Articles 16-19"
  cites            = source.gdpr_2016_679
}

influence {
  from             = [dp.export_and_objection_policy]
  to               = fr.portability_and_objection
  effect           = "material"
  mechanism        = "Export formatting and objection evaluation rules directly satisfy Articles 20 and 21."
  mechanism_source = "source"
  source           = "Articles 20, 21"
  cites            = source.gdpr_2016_679
}

# Off-diagonal material influences (lower-triangular)
influence {
  from             = [dp.automated_decision_review_gate]
  to               = fr.transparent_notices
  effect           = "material"
  mechanism        = "Articles 13(2)(f) and 14(2)(g) require disclosing the existence, logic, significance, and envisaged consequences of solely automated decision-making."
  mechanism_source = "source"
  source           = "Articles 13(2)(f), 14(2)(g)"
  cites            = source.gdpr_2016_679
}

influence {
  from             = [dp.automated_decision_review_gate]
  to               = fr.timely_request_fulfillment
  effect           = "material"
  mechanism        = "Article 15(1)(h) requires access responses to include information about solely automated decision-making, including profiling."
  mechanism_source = "source"
  source           = "Article 15(1)(h)"
  cites            = source.gdpr_2016_679
}

influence {
  from             = [dp.layered_privacy_notice_contract]
  to               = fr.timely_request_fulfillment
  effect           = "material"
  mechanism        = "Notice clarity and accurate contact channels facilitate data subjects submitting valid requests under Article 12(2)."
  mechanism_source = "source"
  source           = "Article 12(2)"
  cites            = source.gdpr_2016_679
}

influence {
  from             = [dp.request_deadline_and_access_procedure]
  to               = fr.correction_erasure_restriction
  effect           = "material"
  mechanism        = "Article 12(2)-(6) intake, verification, and deadline controls govern timely fulfillment of Articles 16-19 requests."
  mechanism_source = "source"
  source           = "Articles 12(2)-(6), 16-19"
  cites            = source.gdpr_2016_679
}

influence {
  from             = [dp.request_deadline_and_access_procedure]
  to               = fr.portability_and_objection
  effect           = "material"
  mechanism        = "Article 12(2)-(6) intake, verification, and deadline controls govern timely fulfillment of Articles 20-21 requests."
  mechanism_source = "source"
  source           = "Articles 12(2)-(6), 20-21"
  cites            = source.gdpr_2016_679
}

cells "rights_other_zeros" {
  scope    = dp.rights_transparency_mechanism
  unlisted = "none"
  because  = "Notice templates state the statutory existence of rights without depending on internal execution of Articles 16-21; automated decision gating (DP2.1) is independent of notice and request mechanics; Article 16-19 mutation rules (DP2.4) do not define Article 20 export format or Article 21 objection grounds."
  origin   = "inferred"
}

expect "rights_decoupled" {
  scope          = dp.rights_transparency_mechanism
  classification = "decoupled"
  order = [
    dp.automated_decision_review_gate,
    dp.layered_privacy_notice_contract,
    dp.request_deadline_and_access_procedure,
    dp.mutation_and_recipient_notice_policy,
    dp.export_and_objection_policy,
  ]
  basis = "source"
}
