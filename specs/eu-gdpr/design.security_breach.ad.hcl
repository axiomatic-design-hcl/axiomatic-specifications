fr "security_of_processing" {
  alias     = "FR4.1"
  parent    = dp.security_breach_controls
  statement = "Implement appropriate technical and organisational measures considering state of the art, costs, context, and risk to ensure ongoing confidentiality, integrity, availability, resilience, pseudonymisation or encryption where appropriate, restoration capability, and regular effectiveness testing (Articles 5(1)(f), 32)."
  origin    = "source"
  cites     = source.gdpr_2016_679

  criterion "appropriate_security_level" {
    statement      = "Security controls address confidentiality, integrity, availability, resilience, timely restoration, and regular testing proportionate to identified risks to rights and freedoms."
    allocated_from = fr.security_and_breach_response.criterion.risk_proportionate_security
    origin         = "source"
    cites          = source.gdpr_2016_679
  }
}

fr "authority_breach_notification" {
  alias     = "FR4.2"
  parent    = dp.security_breach_controls
  statement = "Ensure processors notify the controller without undue delay after becoming aware of a personal data breach (Article 33(2)), document all personal data breaches (Article 33(5)), and notify the supervisory authority where feasible within 72 hours unless unlikely to result in risk (Article 33(1))."
  origin    = "source"
  cites     = source.gdpr_2016_679

  criterion "authority_notification_deadline" {
    statement      = "Notify qualifying personal data breaches to the competent supervisory authority without undue delay and, where feasible, not later than 72 hours after becoming aware, providing reasons for any delay (Article 33(1))."
    metric         = "authority_notification_time"
    op             = "<="
    value          = 72
    unit           = "hours"
    allocated_from = fr.security_and_breach_response.criterion.risk_proportionate_security
    origin         = "source"
    cites          = source.gdpr_2016_679
  }

  criterion "breach_register_maintained" {
    statement      = "Controller documents all personal data breaches, including facts, effects, and remedial action taken, enabling authority verification (Article 33(5))."
    allocated_from = fr.security_and_breach_response.criterion.risk_proportionate_security
    origin         = "source"
    cites          = source.gdpr_2016_679
  }
}

fr "subject_breach_communication" {
  alias     = "FR4.3"
  parent    = dp.security_breach_controls
  statement = "When a personal data breach is likely to result in a high risk to the rights and freedoms of natural persons, communicate the breach to the data subject without undue delay in clear and plain language, applying Article 34(3) exceptions where met (Article 34)."
  origin    = "source"
  cites     = source.gdpr_2016_679

  criterion "high_risk_subject_communication" {
    statement      = "High-risk breaches are communicated without undue delay in clear and plain language with required Article 33(3)(b)-(d) details unless an Article 34(3) exception applies (with public notice where direct contact is disproportionate)."
    allocated_from = fr.security_and_breach_response.criterion.risk_proportionate_security
    origin         = "source"
    cites          = source.gdpr_2016_679
  }
}

dp "risk_proportionate_security_baseline" {
  alias          = "DP4.1"
  controls       = [fr.security_of_processing]
  responsibility = "Risk-based technical and organisational security baseline covering access control, pseudonymisation, encryption, resilience, recovery, and periodic effectiveness testing."
  decision       = "selected"
  origin         = "proposed"
  cites          = source.gdpr_2016_679
}

dp "authority_breach_reporting_procedure" {
  alias          = "DP4.2"
  controls       = [fr.authority_breach_notification]
  responsibility = "Breach intake, processor escalation, risk triage, breach log, and 72-hour phased supervisory authority notification procedure."
  decision       = "selected"
  origin         = "proposed"
  cites          = source.gdpr_2016_679
}

dp "subject_breach_communication_procedure" {
  alias          = "DP4.3"
  controls       = [fr.subject_breach_communication]
  responsibility = "High-risk breach evaluation, Article 34(3) exemption check, plain-language data subject notification, and public-communication fallback procedure."
  decision       = "selected"
  origin         = "proposed"
  cites          = source.gdpr_2016_679
}

# Diagonal influences
influence {
  from             = [dp.risk_proportionate_security_baseline]
  to               = fr.security_of_processing
  effect           = "material"
  mechanism        = "The security baseline directly determines confidentiality, integrity, availability, resilience, recovery, and testing compliance under Article 32."
  mechanism_source = "source"
  source           = "Articles 5(1)(f), 32"
  cites            = source.gdpr_2016_679
}

influence {
  from             = [dp.authority_breach_reporting_procedure]
  to               = fr.authority_breach_notification
  effect           = "material"
  mechanism        = "Processor escalation, triage, breach logging, and notification workflows directly determine Article 33 timeliness and documentation."
  mechanism_source = "source"
  source           = "Article 33"
  cites            = source.gdpr_2016_679
}

influence {
  from             = [dp.subject_breach_communication_procedure]
  to               = fr.subject_breach_communication
  effect           = "material"
  mechanism        = "High-risk evaluation, exception checks, and plain-language communication procedures directly satisfy Article 34."
  mechanism_source = "source"
  source           = "Article 34"
  cites            = source.gdpr_2016_679
}

# Off-diagonal material influences (lower-triangular)
influence {
  from             = [dp.risk_proportionate_security_baseline]
  to               = fr.authority_breach_notification
  effect           = "material"
  mechanism        = "Preventive safeguards such as encryption or isolation affect the likelihood and severity of risk to individuals and therefore whether Article 33(1) notification is triggered."
  mechanism_source = "source"
  source           = "Articles 32, 33(1)"
  cites            = source.gdpr_2016_679
}

influence {
  from             = [dp.risk_proportionate_security_baseline]
  to               = fr.subject_breach_communication
  effect           = "material"
  mechanism        = "Article 34(3)(a) exempts direct data subject notification when prior technical measures (such as encryption) render compromised data unintelligible."
  mechanism_source = "source"
  source           = "Articles 32(1)(a), 34(3)(a)"
  cites            = source.gdpr_2016_679
}

influence {
  from             = [dp.authority_breach_reporting_procedure]
  to               = fr.subject_breach_communication
  effect           = "material"
  mechanism        = "Article 34(2) requires communicating the Article 33(3)(b)-(d) facts collected by the authority breach reporting procedure, and relies on its breach triage."
  mechanism_source = "source"
  source           = "Articles 33(3), 34(2)"
  cites            = source.gdpr_2016_679
}

cells "security_breach_upper_zeros" {
  scope    = dp.security_breach_controls
  unlisted = "none"
  because  = "Notification and communication procedures (DP4.2, DP4.3) operate after a breach occurs and do not alter the Article 32 preventive security baseline (FR4.1), nor does subject communication (DP4.3) alter the 72-hour authority notification duty (FR4.2)."
  origin   = "inferred"
}

expect "security_breach_decoupled" {
  scope          = dp.security_breach_controls
  classification = "decoupled"
  order = [
    dp.risk_proportionate_security_baseline,
    dp.authority_breach_reporting_procedure,
    dp.subject_breach_communication_procedure,
  ]
  basis = "source"
}
