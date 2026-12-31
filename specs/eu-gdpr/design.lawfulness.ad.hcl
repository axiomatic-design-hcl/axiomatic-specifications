fr "legal_basis_verification" {
  alias     = "FR1.1"
  parent    = dp.lawfulness_and_purpose_policy
  statement = "Select and record a valid Article 6 legal basis (and an Article 9(2) condition or Article 10 authority where applicable) before any personal data processing begins. Consent execution validity is handled by FR1.2."
  origin    = "source"
  cites     = source.gdpr_2016_679

  criterion "valid_basis_assigned" {
    statement      = "Every processing activity maps to at least one lawful basis under Article 6(1), plus an Article 9(2) exception or Article 10 basis when processing special categories or criminal offence data."
    allocated_from = fr.lawful_processing.criterion.substantive_lawfulness
    origin         = "source"
    cites          = source.gdpr_2016_679
  }
}

fr "consent_conditions" {
  alias     = "FR1.2"
  parent    = dp.lawfulness_and_purpose_policy
  statement = "Where processing relies on consent, ensure consent is freely given, specific, informed, unambiguous, demonstrable, withdrawable as easily as given, and authorized by the parental holder for children below the applicable Member State age threshold (Articles 7-8)."
  origin    = "source"
  cites     = source.gdpr_2016_679

  criterion "demonstrable_withdrawal" {
    statement      = "Controller can demonstrate consent was given and allows withdrawal without detriment as easily as giving consent (Article 7(1)-(3))."
    allocated_from = fr.lawful_processing.criterion.substantive_lawfulness
    origin         = "source"
    cites          = source.gdpr_2016_679
  }

  criterion "child_consent_age_range" {
    statement      = "For information society services offered directly to a child on consent, lawful digital age threshold lies between 13 and 16 years per Member State law (Article 8(1))."
    metric         = "child_consent_age_threshold"
    op             = "in"
    value          = { min = 13, max = 16 }
    unit           = "years"
    allocated_from = fr.lawful_processing.criterion.substantive_lawfulness
    origin         = "source"
    cites          = source.gdpr_2016_679
  }
}

fr "purpose_and_minimization" {
  alias     = "FR1.3"
  parent    = dp.lawfulness_and_purpose_policy
  statement = "Limit collection and processing to specified, explicit, and legitimate purposes, restrict personal data to what is adequate, relevant, and necessary, keep data accurate, and do not retain identification beyond necessity (Articles 5(1)(b)-(d), 11)."
  origin    = "source"
  cites     = source.gdpr_2016_679

  criterion "minimal_accurate_purpose_bound" {
    statement      = "Collected attributes are necessary for declared explicit purposes, inaccurate data are rectified or erased without delay, and processing not requiring identification does not force acquisition of extra identifying data."
    allocated_from = fr.lawful_processing.criterion.substantive_lawfulness
    origin         = "source"
    cites          = source.gdpr_2016_679
  }
}

fr "storage_limitation" {
  alias     = "FR1.4"
  parent    = dp.lawfulness_and_purpose_policy
  statement = "Keep personal data in a form permitting identification of data subjects for no longer than necessary for the purposes of processing, except where Article 89(1) archiving, research, or statistical safeguards apply (Article 5(1)(e))."
  origin    = "source"
  cites     = source.gdpr_2016_679

  criterion "bounded_identifiable_retention" {
    statement      = "Every data category has a justified retention limit tied to its processing purpose and is erased or anonymised when that limit expires."
    allocated_from = fr.lawful_processing.criterion.substantive_lawfulness
    origin         = "source"
    cites          = source.gdpr_2016_679
  }
}

dp "legal_basis_gate" {
  alias          = "DP1.1"
  controls       = [fr.legal_basis_verification]
  responsibility = "Pre-processing legal-basis registry mapping each processing activity to an Article 6(1) basis and any required Article 9(2) or Article 10 condition."
  decision       = "selected"
  origin         = "proposed"
  cites          = source.gdpr_2016_679
}

dp "consent_lifecycle_policy" {
  alias          = "DP1.2"
  controls       = [fr.consent_conditions]
  responsibility = "Consent capture, proof, withdrawal, and Article 8 parental-authorization verification rules applied when consent is selected."
  decision       = "selected"
  origin         = "proposed"
  cites          = source.gdpr_2016_679
}

dp "purpose_minimization_policy" {
  alias          = "DP1.3"
  controls       = [fr.purpose_and_minimization]
  responsibility = "Purpose specification catalog, attribute minimisation checks, accuracy maintenance rules, and Article 11 non-identification rules."
  decision       = "selected"
  origin         = "proposed"
  cites          = source.gdpr_2016_679
}

dp "retention_schedule_policy" {
  alias          = "DP1.4"
  controls       = [fr.storage_limitation]
  responsibility = "Category-level retention schedule and expiration disposition rules enforcing erasure or anonymisation once purposes conclude."
  decision       = "selected"
  origin         = "proposed"
  cites          = source.gdpr_2016_679
}

# Diagonal influences
influence {
  from             = [dp.legal_basis_gate]
  to               = fr.legal_basis_verification
  effect           = "material"
  mechanism        = "The legal-basis registry determines whether processing has a recorded valid basis under Articles 6, 9, and 10."
  mechanism_source = "source"
  source           = "Articles 6, 9, 10"
  cites            = source.gdpr_2016_679
}

influence {
  from             = [dp.consent_lifecycle_policy]
  to               = fr.consent_conditions
  effect           = "material"
  mechanism        = "Consent capture, proof, withdrawal, and parental-authorization rules directly satisfy Articles 7 and 8."
  mechanism_source = "source"
  source           = "Articles 7, 8"
  cites            = source.gdpr_2016_679
}

influence {
  from             = [dp.purpose_minimization_policy]
  to               = fr.purpose_and_minimization
  effect           = "material"
  mechanism        = "Purpose specification and minimisation rules enforce Articles 5(1)(b)-(d) and 11."
  mechanism_source = "source"
  source           = "Articles 5(1)(b)-(d), 11"
  cites            = source.gdpr_2016_679
}

influence {
  from             = [dp.retention_schedule_policy]
  to               = fr.storage_limitation
  effect           = "material"
  mechanism        = "Category-level retention schedules and expiration rules directly enforce Article 5(1)(e) storage limitation."
  mechanism_source = "source"
  source           = "Article 5(1)(e)"
  cites            = source.gdpr_2016_679
}

# Off-diagonal material influences (lower-triangular)
influence {
  from             = [dp.legal_basis_gate]
  to               = fr.consent_conditions
  effect           = "material"
  mechanism        = "Selecting consent as the legal basis triggers Article 7-8 obligations; selecting a non-consent basis bypasses them."
  mechanism_source = "source"
  source           = "Articles 6(1)(a), 7, 8"
  cites            = source.gdpr_2016_679
}

influence {
  from             = [dp.legal_basis_gate]
  to               = fr.purpose_and_minimization
  effect           = "material"
  mechanism        = "The chosen legal basis constrains compatible secondary purposes under Article 6(4) and which data attributes are necessary."
  mechanism_source = "source"
  source           = "Articles 5(1)(b)-(c), 6(4)"
  cites            = source.gdpr_2016_679
}

influence {
  from             = [dp.legal_basis_gate]
  to               = fr.storage_limitation
  effect           = "material"
  mechanism        = "Legal obligations or contractual durations tied to the selected legal basis bound permissible retention periods."
  mechanism_source = "source"
  source           = "Articles 5(1)(e), 6(1)(b)-(c)"
  cites            = source.gdpr_2016_679
}

influence {
  from             = [dp.consent_lifecycle_policy]
  to               = fr.storage_limitation
  effect           = "material"
  mechanism        = "Consent withdrawal terminates consent-based processing necessity and requires ending identifiable retention unless another basis applies."
  mechanism_source = "source"
  source           = "Articles 5(1)(e), 7(3), 17(1)(b)"
  cites            = source.gdpr_2016_679
}

influence {
  from             = [dp.purpose_minimization_policy]
  to               = fr.storage_limitation
  effect           = "material"
  mechanism        = "Specified purposes directly define when personal data cease to be necessary and must be erased or anonymised."
  mechanism_source = "source"
  source           = "Articles 5(1)(b), 5(1)(e)"
  cites            = source.gdpr_2016_679
}

# Justified zeros (upper-triangular)
cells "lawfulness_upper_zeros" {
  scope    = dp.lawfulness_and_purpose_policy
  unlisted = "none"
  because  = "FR1.1 covers pre-processing basis selection only (not ongoing consent execution); consent rules (DP1.2) do not define purpose minimisation; minimisation and retention rules (DP1.3, DP1.4) operate downstream of basis selection and consent capture without altering them."
  origin   = "inferred"
}

expect "lawfulness_decoupled" {
  scope          = dp.lawfulness_and_purpose_policy
  classification = "decoupled"
  order = [
    dp.legal_basis_gate,
    dp.consent_lifecycle_policy,
    dp.purpose_minimization_policy,
    dp.retention_schedule_policy,
  ]
  basis = "source"
}
