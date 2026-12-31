source "gdpr_2016_679" {
  title = "Regulation (EU) 2016/679 of the European Parliament and of the Council of 27 April 2016 (General Data Protection Regulation)"
  url   = "https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:32016R0679"
  pages = "OJ L 119, 4.5.2016, pp. 1-88"
}

design "eu_gdpr" {
  boundary = "Includes controller and processor obligations for automated or filing-system processing of personal data under Regulation (EU) 2016/679 (Articles 1-49, plus scope and penalty bounds in Articles 2, 3, 83, and 99). Excludes stack-specific process variables (pv blocks), concrete technology implementations, Member State specific derogations outside GDPR minimum rules, Article 2(2) excluded activities, criminal law enforcement (Directive (EU) 2016/680), and supervisory authority or EDPB institutional procedures (Chapters VI-VII)."
  level    = "regulatory_reference_architecture"
  workload = workload.general_processing
  origin   = "source"
  cites    = source.gdpr_2016_679
}

fr "lawful_processing" {
  alias      = "FR1"
  need       = need.protect_fundamental_rights
  bounded_by = [constraint.material_and_territorial_scope, constraint.child_digital_consent_age, constraint.administrative_fines]
  statement  = "Ensure every in-scope processing operation complies with lawfulness, fairness, purpose limitation, data minimisation, accuracy, storage limitation, and special-category safeguards (Articles 5(1)(a)-(e), 6-11). Transparency (Article 5(1)(a)) is allocated to FR2, integrity and confidentiality (Article 5(1)(f)) to FR4, and accountability (Article 5(2)) to FR3."
  origin     = "source"
  cites      = source.gdpr_2016_679

  criterion "substantive_lawfulness" {
    statement = "Every processing operation has a documented valid legal basis, compliant consent where used, minimal accurate data, and enforced retention limits."
    origin    = "source"
    cites     = source.gdpr_2016_679
  }
}

fr "subject_rights_fulfillment" {
  alias      = "FR2"
  need       = need.enable_data_subject_control
  bounded_by = [constraint.material_and_territorial_scope, constraint.free_of_charge_rights, constraint.administrative_fines]
  statement  = "Provide concise, transparent, intelligible processing notices and fulfill valid data subject requests for access, rectification, erasure, restriction, portability, objection, and automated decision safeguards within statutory deadlines (Article 5(1)(a) transparency, Articles 12-22)."
  origin     = "source"
  cites      = source.gdpr_2016_679

  criterion "rights_responsiveness" {
    statement = "Notices disclose required Article 13-14 facts in clear and plain language, and valid Article 15-22 requests receive action or a justified refusal or extension notice within Article 12(3) time limits."
    origin    = "source"
    cites     = source.gdpr_2016_679
  }
}

fr "accountability_governance" {
  alias      = "FR3"
  need       = need.demonstrate_accountability
  bounded_by = [constraint.material_and_territorial_scope, constraint.sme_records_threshold, constraint.administrative_fines]
  statement  = "Embed data protection by design and by default and maintain demonstrable accountability across joint-controller arrangements, processor contracts, records of processing activities, impact assessments, supervisory authority consultation, and DPO oversight (Articles 5(2), 24-31, 35-39)."
  origin     = "source"
  cites      = source.gdpr_2016_679

  criterion "demonstrable_compliance" {
    statement = "The controller and processor can demonstrate compliance with applicable GDPR governance, record-keeping, contract, DPIA, and DPO obligations."
    origin    = "source"
    cites     = source.gdpr_2016_679
  }
}

fr "security_and_breach_response" {
  alias      = "FR4"
  need       = need.safeguard_data_and_notify_breaches
  bounded_by = [constraint.material_and_territorial_scope, constraint.administrative_fines]
  statement  = "Ensure a level of security appropriate to the risk for personal data and detect, document, notify, and communicate qualifying personal data breaches within statutory urgency requirements (Article 5(1)(f), Articles 32-34)."
  origin     = "source"
  cites      = source.gdpr_2016_679

  criterion "risk_proportionate_security" {
    statement = "Processing maintains confidentiality, integrity, availability, and resilience proportionate to risk, and qualifying breaches are documented and notified to authorities and high-risk affected subjects per Articles 33 and 34."
    origin    = "source"
    cites     = source.gdpr_2016_679
  }
}

fr "cross_border_safeguards" {
  alias      = "FR5"
  need       = need.preserve_protection_across_borders
  bounded_by = [constraint.material_and_territorial_scope, constraint.administrative_fines]
  statement  = "Ensure any transfer of personal data to a third country or international organisation satisfies Chapter V conditions so the Regulation's level of protection is not undermined (Articles 44-49)."
  origin     = "source"
  cites      = source.gdpr_2016_679

  criterion "continuity_of_protection" {
    statement = "Every third-country or international-organisation transfer is authorized by a valid adequacy decision, appropriate safeguard instrument, or permitted Article 49 derogation."
    origin    = "source"
    cites     = source.gdpr_2016_679
  }
}

dp "lawfulness_and_purpose_policy" {
  alias          = "DP1"
  controls       = [fr.lawful_processing]
  responsibility = "Define and enforce the purpose-bound legal-basis policy, consent lifecycle rules, minimisation rules, and retention schedule governing all processing."
  decision       = "selected"
  bounded_by     = [constraint.stack_independence]
  origin         = "proposed"
  cites          = source.gdpr_2016_679
}

dp "rights_transparency_mechanism" {
  alias          = "DP2"
  controls       = [fr.subject_rights_fulfillment]
  responsibility = "Define privacy notice contracts, identity-verification rules, deadline-tracked request handling procedures, and automated-decision contestation safeguards."
  decision       = "selected"
  bounded_by     = [constraint.stack_independence]
  origin         = "proposed"
  cites          = source.gdpr_2016_679
}

dp "governance_control_framework" {
  alias          = "DP3"
  controls       = [fr.accountability_governance]
  responsibility = "Define operational governance for design-by-default rules, joint-controller and processor contracts, Article 30 processing registers, DPIAs, prior consultation, and DPO charter."
  decision       = "selected"
  bounded_by     = [constraint.stack_independence]
  origin         = "proposed"
  cites          = source.gdpr_2016_679
}

dp "security_breach_controls" {
  alias          = "DP4"
  controls       = [fr.security_and_breach_response]
  responsibility = "Define risk-proportionate technical and organisational security controls alongside personal data breach detection, assessment, logging, and notification procedures."
  decision       = "selected"
  bounded_by     = [constraint.stack_independence]
  origin         = "proposed"
  cites          = source.gdpr_2016_679
}

dp "transfer_mechanism_gate" {
  alias          = "DP5"
  controls       = [fr.cross_border_safeguards]
  responsibility = "Define pre-transfer eligibility gating across Article 45 adequacy decisions, Article 46-47 appropriate safeguards, and Article 49 derogations."
  decision       = "selected"
  bounded_by     = [constraint.stack_independence]
  origin         = "proposed"
  cites          = source.gdpr_2016_679
}

# Diagonal influences
influence {
  from             = [dp.lawfulness_and_purpose_policy]
  to               = fr.lawful_processing
  effect           = "material"
  mechanism        = "Legal-basis rules, consent conditions, minimisation limits, and retention schedules directly govern compliance with Articles 5(1)(a)-(e) and 6-11."
  mechanism_source = "source"
  source           = "Articles 5(1)(a)-(e), 6-11"
  cites            = source.gdpr_2016_679
}

influence {
  from             = [dp.rights_transparency_mechanism]
  to               = fr.subject_rights_fulfillment
  effect           = "material"
  mechanism        = "Notice contracts and request-handling procedures determine whether disclosures and Article 15-22 actions meet content and timeliness duties."
  mechanism_source = "source"
  source           = "Articles 12-22"
  cites            = source.gdpr_2016_679
}

influence {
  from             = [dp.governance_control_framework]
  to               = fr.accountability_governance
  effect           = "material"
  mechanism        = "Governance policies establish design defaults, contractual terms, Article 30 records, DPIAs, and DPO oversight required to demonstrate compliance."
  mechanism_source = "source"
  source           = "Articles 5(2), 24-31, 35-39"
  cites            = source.gdpr_2016_679
}

influence {
  from             = [dp.security_breach_controls]
  to               = fr.security_and_breach_response
  effect           = "material"
  mechanism        = "Technical and organisational safeguards and breach procedures directly determine risk-proportionate security and timely notification."
  mechanism_source = "source"
  source           = "Articles 5(1)(f), 32-34"
  cites            = source.gdpr_2016_679
}

influence {
  from             = [dp.transfer_mechanism_gate]
  to               = fr.cross_border_safeguards
  effect           = "material"
  mechanism        = "Adequacy, safeguard, and derogation gating controls determine whether third-country transfers satisfy Chapter V continuity of protection."
  mechanism_source = "source"
  source           = "Articles 44-49"
  cites            = source.gdpr_2016_679
}

# Cross-branch off-diagonal influences
influence {
  from             = [dp.lawfulness_and_purpose_policy]
  to               = fr.subject_rights_fulfillment
  effect           = "material"
  mechanism        = "The selected legal basis and purposes determine required notice content (Articles 13-14) and which rights apply (e.g. Article 20 portability, Article 21 objection, Article 17 exceptions)."
  mechanism_source = "source"
  source           = "Articles 13-14, 17, 20-21"
  cites            = source.gdpr_2016_679
}

influence {
  from             = [dp.lawfulness_and_purpose_policy]
  to               = fr.accountability_governance
  effect           = "material"
  mechanism        = "Authorized purposes, special-category data (Article 9/10), and erasure time limits directly populate Article 30(1)(b)-(f) records and trigger Article 35 DPIAs and Article 37 DPO designation."
  mechanism_source = "source"
  source           = "Articles 30(1)(f), 35, 37"
  cites            = source.gdpr_2016_679
}

influence {
  from             = [dp.lawfulness_and_purpose_policy]
  to               = fr.security_and_breach_response
  effect           = "material"
  mechanism        = "Data sensitivity (including Article 9/10 data) and retention volume approved by DP1 change the Article 32 risk profile and breach impact severity under Articles 33-34."
  mechanism_source = "source"
  source           = "Articles 9-10, 32-34"
  cites            = source.gdpr_2016_679
}

influence {
  from             = [dp.lawfulness_and_purpose_policy]
  to               = fr.cross_border_safeguards
  effect           = "material"
  mechanism        = "Article 44 requires processing underlying any transfer to comply with the rest of the Regulation, so changing legal basis or purpose changes transfer lawfulness."
  mechanism_source = "source"
  source           = "Article 44"
  cites            = source.gdpr_2016_679
}

influence {
  from             = [dp.governance_control_framework]
  to               = fr.subject_rights_fulfillment
  effect           = "material"
  mechanism        = "DPO designation and controller/representative identity established by DP3 alter the mandatory contact details disclosed in Article 13(1)(a)-(b) and 14(1)(a)-(b) notices."
  mechanism_source = "source"
  source           = "Articles 13(1)(a)-(b), 14(1)(a)-(b), 37"
  cites            = source.gdpr_2016_679
}

influence {
  from             = [dp.governance_control_framework]
  to               = fr.security_and_breach_response
  effect           = "material"
  mechanism        = "Article 28 processor contracts establish mandatory breach-reporting obligations (Article 33(2)) and Article 35 DPIAs identify risk-mitigation measures required under Article 32."
  mechanism_source = "source"
  source           = "Articles 28(3)(f), 32, 33(2), 35"
  cites            = source.gdpr_2016_679
}

influence {
  from             = [dp.governance_control_framework]
  to               = fr.cross_border_safeguards
  effect           = "material"
  mechanism        = "Article 28(3)(a) documented instructions govern whether processors may transfer personal data to third countries or international organisations."
  mechanism_source = "source"
  source           = "Article 28(3)(a)"
  cites            = source.gdpr_2016_679
}

influence {
  from             = [dp.security_breach_controls]
  to               = fr.accountability_governance
  effect           = "material"
  mechanism        = "Article 30(1)(g) requires recording a general description of the technical and organisational security measures referred to in Article 32(1)."
  mechanism_source = "source"
  source           = "Article 30(1)(g)"
  cites            = source.gdpr_2016_679
}

influence {
  from             = [dp.security_breach_controls]
  to               = fr.cross_border_safeguards
  effect           = "material"
  mechanism        = "Technical protection measures such as encryption determine whether transferred personal data preserve an equivalent level of protection under Chapter V."
  mechanism_source = "source"
  source           = "Articles 32, 44, 46"
  cites            = source.gdpr_2016_679
}

influence {
  from             = [dp.transfer_mechanism_gate]
  to               = fr.subject_rights_fulfillment
  effect           = "material"
  mechanism        = "Adding or changing third-country transfer mechanisms changes mandatory disclosures under Articles 13(1)(f), 14(1)(f), and 15(2)."
  mechanism_source = "source"
  source           = "Articles 13(1)(f), 14(1)(f), 15(2)"
  cites            = source.gdpr_2016_679
}

influence {
  from             = [dp.transfer_mechanism_gate]
  to               = fr.accountability_governance
  effect           = "material"
  mechanism        = "Article 30(1)(e) requires documenting third-country transfers and suitable safeguards in the records of processing activities."
  mechanism_source = "source"
  source           = "Article 30(1)(e)"
  cites            = source.gdpr_2016_679
}

influence {
  from             = [dp.transfer_mechanism_gate]
  to               = fr.security_and_breach_response
  effect           = "material"
  mechanism        = "Transferring processing to a third-country recipient changes the Article 32 threat surface and cross-border breach-notification coordination."
  mechanism_source = "inferred"
  source           = "Articles 32-34, 44"
  cites            = source.gdpr_2016_679
}

# Justified zeros at top level
influence {
  from    = [dp.rights_transparency_mechanism, dp.governance_control_framework, dp.security_breach_controls, dp.transfer_mechanism_gate]
  to      = fr.lawful_processing
  effect  = "none"
  because = "FR1 excludes transparency (FR2), integrity and confidentiality (FR4), and accountability (FR3); changing rights workflows, governance records, security measures, or transfer gates does not alter whether an operation has a valid Article 6-10 legal basis, consent, minimisation, or retention rule."
  origin  = "inferred"
}

influence {
  from    = [dp.security_breach_controls]
  to      = fr.subject_rights_fulfillment
  effect  = "none"
  because = "Under normal processing without an active breach, breach communication (Article 34) is allocated to FR4 and requester identity verification belongs to DP2, so security controls do not alter rights fulfillment outcomes."
  under   = context.normal_processing
  origin  = "inferred"
}

influence {
  from             = [dp.security_breach_controls]
  to               = fr.subject_rights_fulfillment
  effect           = "material"
  mechanism        = "During an active breach incident, integrity, availability, or confidentiality loss can degrade the accuracy, completeness, or availability of data provided under Articles 15-20."
  mechanism_source = "inferred"
  under            = context.breach_incident
  cites            = source.gdpr_2016_679
}

influence {
  from    = [dp.rights_transparency_mechanism]
  to      = fr.accountability_governance
  effect  = "none"
  because = "Article 30(1) records processing purposes, categories, recipients, transfers, retention limits, and security measures, not the internal design of rights-fulfillment workflows."
  origin  = "inferred"
}

influence {
  from    = [dp.rights_transparency_mechanism]
  to      = fr.security_and_breach_response
  effect  = "none"
  because = "Notice formatting and request workflows do not define Article 32 security baselines or Article 33-34 breach notification thresholds."
  origin  = "inferred"
}

influence {
  from    = [dp.rights_transparency_mechanism]
  to      = fr.cross_border_safeguards
  effect  = "none"
  because = "Rights disclosure and fulfillment procedures do not alter Chapter V adequacy decisions, Article 46 safeguards, or Article 49 derogation eligibility."
  origin  = "inferred"
}

coupling "governance_security_transfer_cycle" {
  scope = design.eu_gdpr
  affects = [
    fr.accountability_governance,
    dp.governance_control_framework,
    fr.security_and_breach_response,
    dp.security_breach_controls,
    fr.cross_border_safeguards,
    dp.transfer_mechanism_gate,
  ]
  reason        = "In GDPR, governance (Article 28 contracts, Article 30 registers, Article 35 DPIAs), security and breach response (Articles 32-34), and international transfers (Articles 44-49) mutually constrain one another."
  decision      = "Retain explicit coupling at the regulatory reference level; downstream architectures can reduce it by separating static governance policy from operational Article 30 registers and by scoping transfers to EEA-only processing where possible."
  residual_risk = "Changes to security controls, third-country transfers, or processor contracts can invalidate Article 30 records, DPIAs, and Article 13-15 disclosures until reconciled."
  origin        = "inferred"
  cites         = source.gdpr_2016_679
}

expect "top_level_classification" {
  scope          = design.eu_gdpr
  classification = "coupled"
  basis          = "source"
  under          = context.normal_processing
}

expect "top_level_classification_breach" {
  scope          = design.eu_gdpr
  classification = "coupled"
  basis          = "source"
  under          = context.breach_incident
}
