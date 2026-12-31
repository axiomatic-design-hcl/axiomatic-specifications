fr "adequacy_verification" {
  alias     = "FR5.1"
  parent    = dp.transfer_mechanism_gate
  statement = "Permit cross-border transfers without specific authorisation only when a valid European Commission adequacy decision covers the destination country, territory, sector, or international organisation (Articles 44-45)."
  origin    = "source"
  cites     = source.gdpr_2016_679

  criterion "valid_adequacy_coverage" {
    statement      = "Transfers relying on Article 45 verify an active, applicable European Commission adequacy decision prior to data transfer."
    allocated_from = fr.cross_border_safeguards.criterion.continuity_of_protection
    origin         = "source"
    cites          = source.gdpr_2016_679
  }
}

fr "appropriate_safeguards" {
  alias     = "FR5.2"
  parent    = dp.transfer_mechanism_gate
  statement = "In the absence of an Article 45 adequacy decision, permit regular cross-border transfers only with Article 46 appropriate safeguards (including Article 47 binding corporate rules or standard data protection clauses) providing enforceable rights and effective legal remedies (Articles 46-47)."
  origin    = "source"
  cites     = source.gdpr_2016_679

  criterion "enforceable_transfer_safeguards" {
    statement      = "Non-adequate regular transfers bind recipients with a valid Article 46 or Article 47 instrument ensuring enforceable data subject rights and effective legal remedies."
    allocated_from = fr.cross_border_safeguards.criterion.continuity_of_protection
    origin         = "source"
    cites          = source.gdpr_2016_679
  }
}

fr "specific_derogations" {
  alias     = "FR5.3"
  parent    = dp.transfer_mechanism_gate
  statement = "In the absence of both an Article 45 adequacy decision and Article 46 appropriate safeguards, permit transfers strictly under enumerated Article 49 derogations (such as explicit informed consent, contract necessity, or compelling legitimate interests with safeguards and authority notification) (Article 49)."
  origin    = "source"
  cites     = source.gdpr_2016_679

  criterion "strict_derogation_eligibility" {
    statement      = "Fallback transfers satisfy every condition of a named Article 49(1) derogation, including explicit risk warnings for consent or notification duties for compelling legitimate interests."
    allocated_from = fr.cross_border_safeguards.criterion.continuity_of_protection
    origin         = "source"
    cites          = source.gdpr_2016_679
  }
}

dp "adequacy_decision_check" {
  alias          = "DP5.1"
  controls       = [fr.adequacy_verification]
  responsibility = "Pre-transfer check validating destination eligibility against active European Commission Article 45 adequacy decisions and their scope conditions."
  decision       = "selected"
  origin         = "proposed"
  cites          = source.gdpr_2016_679
}

dp "safeguard_instrument_policy" {
  alias          = "DP5.2"
  controls       = [fr.appropriate_safeguards]
  responsibility = "Selection and execution policy for Article 46 appropriate safeguards (such as standard data protection clauses) and Article 47 binding corporate rules."
  decision       = "selected"
  origin         = "proposed"
  cites          = source.gdpr_2016_679
}

dp "derogation_exception_gate" {
  alias          = "DP5.3"
  controls       = [fr.specific_derogations]
  responsibility = "Strict exception gate verifying Article 49(1) derogation conditions, documenting non-repetitive limits, and notifying supervisory authorities where required."
  decision       = "selected"
  origin         = "proposed"
  cites          = source.gdpr_2016_679
}

# Diagonal influences
influence {
  from             = [dp.adequacy_decision_check]
  to               = fr.adequacy_verification
  effect           = "material"
  mechanism        = "Checking destination coverage against active Article 45 decisions directly governs adequacy-based transfer validity."
  mechanism_source = "source"
  source           = "Article 45"
  cites            = source.gdpr_2016_679
}

influence {
  from             = [dp.safeguard_instrument_policy]
  to               = fr.appropriate_safeguards
  effect           = "material"
  mechanism        = "Contractual and binding corporate rule instruments directly satisfy Articles 46 and 47."
  mechanism_source = "source"
  source           = "Articles 46, 47"
  cites            = source.gdpr_2016_679
}

influence {
  from             = [dp.derogation_exception_gate]
  to               = fr.specific_derogations
  effect           = "material"
  mechanism        = "Exception gating and documentation rules directly enforce Article 49 derogation constraints."
  mechanism_source = "source"
  source           = "Article 49"
  cites            = source.gdpr_2016_679
}

# Off-diagonal material influences (lower-triangular)
influence {
  from             = [dp.adequacy_decision_check]
  to               = fr.appropriate_safeguards
  effect           = "material"
  mechanism        = "Article 46 appropriate safeguards are triggered only in the absence of a valid Article 45 adequacy decision."
  mechanism_source = "source"
  source           = "Article 46(1)"
  cites            = source.gdpr_2016_679
}

influence {
  from             = [dp.adequacy_decision_check]
  to               = fr.specific_derogations
  effect           = "material"
  mechanism        = "Article 49 derogations apply only in the absence of a valid Article 45 adequacy decision."
  mechanism_source = "source"
  source           = "Article 49(1)"
  cites            = source.gdpr_2016_679
}

influence {
  from             = [dp.safeguard_instrument_policy]
  to               = fr.specific_derogations
  effect           = "material"
  mechanism        = "Article 49 derogations apply only when Article 46 appropriate safeguards (including binding corporate rules) are absent."
  mechanism_source = "source"
  source           = "Article 49(1)"
  cites            = source.gdpr_2016_679
}

cells "transfers_upper_zeros" {
  scope    = dp.transfer_mechanism_gate
  unlisted = "none"
  because  = "Chapter V defines a strict fallback hierarchy: Article 46 safeguards (DP5.2) and Article 49 derogations (DP5.3) do not alter whether a Commission adequacy decision exists (FR5.1), and Article 49 derogations (DP5.3) do not alter Article 46 safeguard validity (FR5.2)."
  origin   = "source"
  cites    = source.gdpr_2016_679
}

expect "transfers_decoupled" {
  scope          = dp.transfer_mechanism_gate
  classification = "decoupled"
  order = [
    dp.adequacy_decision_check,
    dp.safeguard_instrument_policy,
    dp.derogation_exception_gate,
  ]
  basis = "source"
}
