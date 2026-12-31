stakeholder "data_subject" {
  role   = "Natural person whose personal data are processed (Article 4(1))."
  origin = "source"
  cites  = source.gdpr_2016_679
}

stakeholder "controller" {
  role   = "Natural or legal person, public authority, agency or other body determining purposes and means of processing (Article 4(7))."
  origin = "source"
  cites  = source.gdpr_2016_679
}

stakeholder "processor" {
  role   = "Natural or legal person, public authority, agency or other body processing personal data on behalf of the controller (Article 4(8))."
  origin = "source"
  cites  = source.gdpr_2016_679
}

stakeholder "supervisory_authority" {
  role   = "Independent public authority monitoring the application of Regulation (EU) 2016/679 (Article 4(21), Article 51)."
  origin = "source"
  cites  = source.gdpr_2016_679
}

stakeholder "dpo" {
  role   = "Data protection officer informing, advising, and monitoring compliance (Articles 37-39)."
  origin = "source"
  cites  = source.gdpr_2016_679
}

stakeholder "parental_holder" {
  role   = "Holder of parental responsibility authorizing consent for a child below the applicable digital consent age (Article 8(1))."
  origin = "source"
  cites  = source.gdpr_2016_679
}

need "protect_fundamental_rights" {
  statement   = "Process personal data lawfully, fairly, for specified purposes, and with minimal necessary retention."
  why         = "Protect fundamental rights and freedoms of natural persons, in particular their right to the protection of personal data (Article 1(2))."
  stakeholder = stakeholder.data_subject
  origin      = "source"
  cites       = source.gdpr_2016_679
}

need "enable_data_subject_control" {
  statement   = "Understand personal data processing and exercise statutory data subject rights within clear deadlines."
  why         = "Enable natural persons to verify lawfulness, correct inaccuracies, object, export, or erase data (Chapter III, Articles 12-22)."
  stakeholder = stakeholder.data_subject
  origin      = "source"
  cites       = source.gdpr_2016_679
}

need "demonstrate_accountability" {
  statement   = "Embed data protection into operations and demonstrate compliance to supervisory authorities."
  why         = "Satisfy controller and processor accountability duties across design, contracts, records, impact assessments, and oversight (Articles 5(2), 24-30, 35-39)."
  stakeholder = stakeholder.controller
  origin      = "source"
  cites       = source.gdpr_2016_679
}

need "safeguard_data_and_notify_breaches" {
  statement   = "Protect personal data against unauthorized access, loss, or alteration and alert authorities and affected individuals of qualifying breaches."
  why         = "Preserve integrity, confidentiality, availability, and resilience while limiting harm from personal data breaches (Articles 5(1)(f), 32-34)."
  stakeholder = stakeholder.supervisory_authority
  origin      = "source"
  cites       = source.gdpr_2016_679
}

need "preserve_protection_across_borders" {
  statement   = "Prevent transfers to third countries or international organisations from undermining the level of protection guaranteed by the Regulation."
  why         = "Ensure continuity of personal data protection outside the Union (Chapter V, Articles 44-49)."
  stakeholder = stakeholder.data_subject
  origin      = "source"
  cites       = source.gdpr_2016_679
}

constraint "material_and_territorial_scope" {
  statement = "Applies to automated or filing-system processing of personal data under EU establishment, offering goods or services to EU data subjects, or monitoring their behaviour in the EU; excludes Article 2(2) activities such as purely personal or household activity."
  kind      = "regulatory_scope"
  origin    = "source"
  cites     = source.gdpr_2016_679
}

constraint "child_digital_consent_age" {
  statement = "For information society services offered directly to a child on the basis of consent, lawful age is at least 16 years unless Member State law sets a lower age not below 13 years (Article 8(1))."
  kind      = "regulatory"
  origin    = "source"
  cites     = source.gdpr_2016_679
}

constraint "sme_records_threshold" {
  statement = "Enterprises or organisations employing fewer than 250 persons are exempt from Article 30(1)-(2) record-keeping unless processing is likely to result in risk, is not occasional, or includes Article 9(1) or Article 10 data (Article 30(5))."
  kind      = "regulatory_threshold"
  origin    = "source"
  cites     = source.gdpr_2016_679
}

constraint "free_of_charge_rights" {
  statement = "Information under Articles 13 and 14 and actions under Articles 15-22 and 34 must be provided free of charge unless a request is manifestly unfounded or excessive (Article 12(5))."
  kind      = "regulatory"
  origin    = "source"
  cites     = source.gdpr_2016_679
}

constraint "administrative_fines" {
  statement = "Non-compliance carries administrative fines up to 10,000,000 EUR or 2% of total worldwide annual turnover (Article 83(4)), and up to 20,000,000 EUR or 4% of total worldwide annual turnover (Article 83(5)), whichever is higher."
  kind      = "risk_bound"
  origin    = "source"
  cites     = source.gdpr_2016_679
}

constraint "stack_independence" {
  statement = "This reference specification excludes process variables (pv blocks), concrete infrastructure bindings, software modules, and programming-language implementations."
  kind      = "specification_convention"
  origin    = "user"
}
