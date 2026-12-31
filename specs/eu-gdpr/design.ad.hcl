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
