fr "dpo_designation_and_independence" {
  alias     = "FR3.1"
  parent    = dp.governance_control_framework
  statement = "Designate a Data Protection Officer where Article 37(1) criteria apply, publish contact details, ensure DPO independence, resources, and reporting to highest management, and assign Article 39 advisory and monitoring tasks (Articles 37-39)."
  origin    = "source"
  cites     = source.gdpr_2016_679

  criterion "independent_dpo_function" {
    statement      = "Whenever mandatory under Article 37(1), a qualified DPO is designated with protected independence, direct highest-management reporting, and no conflict of interest."
    allocated_from = fr.accountability_governance.criterion.demonstrable_compliance
    origin         = "source"
    cites          = source.gdpr_2016_679
  }
}

fr "protection_by_design_and_default" {
  alias     = "FR3.2"
  parent    = dp.governance_control_framework
  statement = "Implement appropriate technical and organisational measures considering state of the art, cost, scope, and risk to integrate data protection principles by design and ensure by default only necessary data are processed (Articles 24-25)."
  origin    = "source"
  cites     = source.gdpr_2016_679

  criterion "embedded_default_protection" {
    statement      = "Measures are embedded into processing design and defaults limit amount, extent, storage, and accessibility of personal data to what is necessary for each specific purpose."
    allocated_from = fr.accountability_governance.criterion.demonstrable_compliance
    origin         = "source"
    cites          = source.gdpr_2016_679
  }
}

fr "joint_and_processor_contracts" {
  alias     = "FR3.3"
  parent    = dp.governance_control_framework
  statement = "Establish transparent joint-controller arrangements (Article 26), designate an EU representative where required (Article 27), bind processors by Article 28 contracts enforcing sufficient guarantees, and restrict processing to documented instructions (Articles 26-29)."
  origin    = "source"
  cites     = source.gdpr_2016_679

  criterion "binding_responsibility_allocation" {
    statement      = "Joint-controller duties, EU representative appointments where required, and Article 28 processor contract clauses (including sub-processor authorization and audit rights) are documented and binding."
    allocated_from = fr.accountability_governance.criterion.demonstrable_compliance
    origin         = "source"
    cites          = source.gdpr_2016_679
  }
}

fr "dpia_and_prior_consultation" {
  alias     = "FR3.4"
  parent    = dp.governance_control_framework
  statement = "Conduct a Data Protection Impact Assessment before processing likely to result in high risk (Article 35) and consult the supervisory authority prior to processing where residual risk remains high despite mitigation measures (Article 36)."
  origin    = "source"
  cites     = source.gdpr_2016_679

  criterion "high_risk_assessment_and_consultation" {
    statement      = "High-risk processing completes a documented Article 35 DPIA (seeking DPO advice where designated) and triggers Article 36 prior consultation when residual risk remains high."
    allocated_from = fr.accountability_governance.criterion.demonstrable_compliance
    origin         = "source"
    cites          = source.gdpr_2016_679
  }
}

fr "processing_records" {
  alias     = "FR3.5"
  parent    = dp.governance_control_framework
  statement = "Maintain Article 30 records of processing activities under controller and processor responsibility and cooperate with supervisory authorities on request (Articles 30-31), respecting the conditional Article 30(5) exemption for organisations under 250 persons."
  origin    = "source"
  cites     = source.gdpr_2016_679

  criterion "complete_ropa_when_required" {
    statement      = "Records contain all mandatory Article 30(1) controller or Article 30(2) processor elements unless all Article 30(5) exemption conditions hold, and are available to the supervisory authority."
    allocated_from = fr.accountability_governance.criterion.demonstrable_compliance
    origin         = "source"
    cites          = source.gdpr_2016_679
  }

  criterion "sme_exemption_headcount_bound" {
    statement      = "Article 30(5) exemption is eligible only when employing fewer than 250 persons (and processing is occasional, not likely to result in risk, and excludes Article 9/10 data)."
    metric         = "sme_exemption_headcount_limit"
    op             = "<"
    value          = 250
    unit           = "persons"
    allocated_from = fr.accountability_governance.criterion.demonstrable_compliance
    origin         = "source"
    cites          = source.gdpr_2016_679
  }
}

dp "dpo_governance_charter" {
  alias          = "DP3.1"
  controls       = [fr.dpo_designation_and_independence]
  responsibility = "DPO designation trigger check, independence charter, reporting line, conflict-of-interest safeguard, and Article 39 task assignment."
  decision       = "selected"
  origin         = "proposed"
  cites          = source.gdpr_2016_679
}

dp "default_minimization_governance" {
  alias          = "DP3.2"
  controls       = [fr.protection_by_design_and_default]
  responsibility = "Design-time and default-configuration review controls ensuring data protection principles are built into processing specifications."
  decision       = "selected"
  origin         = "proposed"
  cites          = source.gdpr_2016_679
}

dp "controller_processor_contract_policy" {
  alias          = "DP3.3"
  controls       = [fr.joint_and_processor_contracts]
  responsibility = "Standardized responsibility allocation templates for joint controllers (Article 26), EU representatives (Article 27), and Article 28 processor contracts and instructions."
  decision       = "selected"
  origin         = "proposed"
  cites          = source.gdpr_2016_679
}

dp "dpia_and_consultation_gate" {
  alias          = "DP3.4"
  controls       = [fr.dpia_and_prior_consultation]
  responsibility = "Pre-launch high-risk screening, structured Article 35 DPIA assessment gate, and Article 36 supervisory authority prior-consultation trigger."
  decision       = "selected"
  origin         = "proposed"
  cites          = source.gdpr_2016_679
}

dp "ropa_register_policy" {
  alias          = "DP3.5"
  controls       = [fr.processing_records]
  responsibility = "Processing-activity register schema, Article 30(5) exemption eligibility evaluation, and Article 31 supervisory authority cooperation procedure."
  decision       = "selected"
  origin         = "proposed"
  cites          = source.gdpr_2016_679
}

# Diagonal influences
influence {
  from             = [dp.dpo_governance_charter]
  to               = fr.dpo_designation_and_independence
  effect           = "material"
  mechanism        = "The DPO charter establishes designation, independence, reporting, and Article 39 advisory tasks."
  mechanism_source = "source"
  source           = "Articles 37-39"
  cites            = source.gdpr_2016_679
}

influence {
  from             = [dp.default_minimization_governance]
  to               = fr.protection_by_design_and_default
  effect           = "material"
  mechanism        = "Design-time and default-configuration reviews directly enforce Article 24 accountability and Article 25 protection by design and default."
  mechanism_source = "source"
  source           = "Articles 24-25"
  cites            = source.gdpr_2016_679
}

influence {
  from             = [dp.controller_processor_contract_policy]
  to               = fr.joint_and_processor_contracts
  effect           = "material"
  mechanism        = "Contract templates and representative designations directly satisfy Articles 26-29."
  mechanism_source = "source"
  source           = "Articles 26-29"
  cites            = source.gdpr_2016_679
}

influence {
  from             = [dp.dpia_and_consultation_gate]
  to               = fr.dpia_and_prior_consultation
  effect           = "material"
  mechanism        = "High-risk screening, DPIA assessment, and prior-consultation triggers directly satisfy Articles 35-36."
  mechanism_source = "source"
  source           = "Articles 35-36"
  cites            = source.gdpr_2016_679
}

influence {
  from             = [dp.ropa_register_policy]
  to               = fr.processing_records
  effect           = "material"
  mechanism        = "Register schemas, exemption checks, and authority-response rules directly satisfy Articles 30-31."
  mechanism_source = "source"
  source           = "Articles 30-31"
  cites            = source.gdpr_2016_679
}

# Off-diagonal material influences
influence {
  from             = [dp.dpo_governance_charter]
  to               = fr.dpia_and_prior_consultation
  effect           = "material"
  mechanism        = "Article 35(2) requires the controller to seek the advice of the DPO, where designated, when carrying out a DPIA."
  mechanism_source = "source"
  source           = "Article 35(2)"
  cites            = source.gdpr_2016_679
}

influence {
  from             = [dp.dpo_governance_charter]
  to               = fr.processing_records
  effect           = "material"
  mechanism        = "Articles 30(1)(a) and 30(2)(a) require recording the name and contact details of the DPO where applicable."
  mechanism_source = "source"
  source           = "Articles 30(1)(a), 30(2)(a)"
  cites            = source.gdpr_2016_679
}

influence {
  from             = [dp.default_minimization_governance]
  to               = fr.joint_and_processor_contracts
  effect           = "material"
  mechanism        = "Article 28(1) requires selecting only processors providing sufficient guarantees to implement appropriate measures satisfying controller obligations."
  mechanism_source = "source"
  source           = "Articles 24-25, 28(1)"
  cites            = source.gdpr_2016_679
}

influence {
  from             = [dp.default_minimization_governance]
  to               = fr.dpia_and_prior_consultation
  effect           = "material"
  mechanism        = "Measures built into processing by design and default alter the severity, likelihood, and residual risk assessed by the Article 35 DPIA."
  mechanism_source = "source"
  source           = "Articles 25, 35(7)"
  cites            = source.gdpr_2016_679
}

influence {
  from             = [dp.controller_processor_contract_policy]
  to               = fr.processing_records
  effect           = "material"
  mechanism        = "Joint controllers, EU representatives (Article 27), and processors established by DP3 populate mandatory Article 30(1)(a) and 30(2)(a) entries."
  mechanism_source = "source"
  source           = "Articles 26-28, 30(1)(a), 30(2)(a)"
  cites            = source.gdpr_2016_679
}

influence {
  from             = [dp.dpia_and_consultation_gate]
  to               = fr.processing_records
  effect           = "material"
  mechanism        = "High-risk processing identified during DPIA disqualifies the Article 30(5) SME exemption and requires maintaining full Article 30 records."
  mechanism_source = "source"
  source           = "Articles 30(5), 35"
  cites            = source.gdpr_2016_679
}

influence {
  from             = [dp.dpia_and_consultation_gate]
  to               = fr.protection_by_design_and_default
  effect           = "material"
  mechanism        = "Mitigation measures required by an Article 35 DPIA feed back into changes to Article 25 design-time and default-configuration controls."
  mechanism_source = "source"
  source           = "Articles 25, 35(7)(d)"
  cites            = source.gdpr_2016_679
}

cells "governance_other_zeros" {
  scope    = dp.governance_control_framework
  unlisted = "none"
  because  = "DPO independence rules do not define Article 25 defaults or contract clauses; Article 30 records document upstream governance choices rather than alter them; processor contracts do not alter DPO designation criteria or Article 25 design-default requirements directly."
  origin   = "inferred"
}

coupling "design_dpia_iteration" {
  scope = dp.governance_control_framework
  affects = [
    fr.protection_by_design_and_default,
    dp.default_minimization_governance,
    fr.dpia_and_prior_consultation,
    dp.dpia_and_consultation_gate,
  ]
  reason        = "Article 25 protection-by-design controls determine the risk assessed by the Article 35 DPIA, while DPIA mitigation requirements drive revisions to Article 25 design defaults before launch."
  decision      = "Preserve explicit iterative review between design defaults and DPIA; escalate to Article 36 prior consultation when residual risk remains high after mitigation."
  residual_risk = "Unbounded design-DPIA rework can delay launch or leave undocumented residual risk if high-risk criteria are not escalated to Article 36 consultation."
  origin        = "inferred"
  cites         = source.gdpr_2016_679
}

expect "governance_coupled" {
  scope          = dp.governance_control_framework
  classification = "coupled"
  basis          = "source"
}
