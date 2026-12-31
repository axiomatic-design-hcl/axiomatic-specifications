# Regulation (EU) 2016/679 (GDPR)

Stack-agnostic `requirements_hcl/core/1` specification derived from:

- **Official source:** Regulation (EU) 2016/679 of the European Parliament and of the Council of 27 April 2016 (OJ L 119, 4.5.2016, pp. 1–88)
- **EUR-Lex URL:** https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:32016R0679

## Files

| File | Contents |
|---|---|
| `needs.ad.hcl` | 6 stakeholders, 5 needs, and 6 constraints (scope, Art. 8 age, Art. 30(5) SME threshold, Art. 12(5) free-of-charge rule, Art. 83 fines, no PVs) |
| `context.ad.hcl` | 3 assumptions, 2 mutually exclusive contexts (`normal_processing`, `breach_incident`), and 1 general workload |
| `design.ad.hcl` | Source record, `design.eu_gdpr` root, FR1–FR5, DP1–DP5, 25 top-level influences (across both contexts), residual coupling, and expectations |
| `design.lawfulness.ad.hcl` | FR1.1–FR1.4 / DP1.1–DP1.4 (Articles 5(1)(b)–(e), 6–11) |
| `design.rights.ad.hcl` | FR2.1–FR2.5 / DP2.1–DP2.5 (Article 5(1)(a) transparency, Articles 12–22) |
| `design.governance.ad.hcl` | FR3.1–FR3.5 / DP3.1–DP3.5 (Articles 5(2), 24–31, 35–39) |
| `design.security_breach.ad.hcl` | FR4.1–FR4.3 / DP4.1–DP4.3 (Article 5(1)(f), Articles 32–34) |
| `design.transfers.ad.hcl` | FR5.1–FR5.3 / DP5.1–DP5.3 (Articles 44–49) |

## Scope and exclusions

- **Included:** Controller and processor obligations under Articles 1–49 plus scope/penalty bounds (Articles 2, 3, 83, 99).
- **Excluded:** Process variables (`pv` blocks), concrete infrastructure or software modules, runtime flows, Member State specific derogations outside GDPR minimum rules, Article 2(2) excluded activities, criminal law enforcement (Directive (EU) 2016/680), and supervisory authority / EDPB institutional rules (Chapters VI–VII).

## Statutory numeric limits captured

| Criterion / constraint | Provision | Value |
|---|---|---|
| `fr.consent_conditions.criterion.child_consent_age_range` | Article 8(1) | `13` to `16` years (Member State range) |
| `fr.timely_request_fulfillment.criterion.initial_response_limit` | Article 12(3) | `<= 1` month |
| `fr.timely_request_fulfillment.criterion.extension_period_limit` | Article 12(3) | `<= 2` months |
| `fr.timely_request_fulfillment.criterion.extension_or_refusal_notice_limit` | Article 12(3)–(4) | `<= 1` month |
| `fr.processing_records.criterion.sme_exemption_headcount_bound` | Article 30(5) | `< 250` persons (conditional exemption) |
| `fr.authority_breach_notification.criterion.authority_notification_deadline` | Article 33(1) | `<= 72` hours |
| `constraint.administrative_fines` | Article 83(4)–(5) | 10M EUR / 2% and 20M EUR / 4% worldwide annual turnover |

All other requirements remain qualitative because the Regulation does not assign numeric thresholds to them.

## Validated matrix classifications

| Scope | Classification | Order / Coupling note |
|---|---|---|
| `design.eu_gdpr` | `coupled` | `FR3/DP3`, `FR4/DP4`, and `FR5/DP5` mutually constrain one another (Art. 28, 30, 32–35, 44–49). |
| `dp.lawfulness_and_purpose_policy` | `decoupled` | `DP1.1` → `DP1.2` → `DP1.3` → `DP1.4` |
| `dp.rights_transparency_mechanism` | `decoupled` | `DP2.1` → `DP2.2` → `DP2.3` → `DP2.4` → `DP2.5` |
| `dp.governance_control_framework` | `coupled` | Iterative feedback between `DP3.2` (Art. 25 design defaults) and `DP3.4` (Art. 35 DPIA). |
| `dp.security_breach_controls` | `decoupled` | `DP4.1` → `DP4.2` → `DP4.3` |
| `dp.transfer_mechanism_gate` | `decoupled` | `DP5.1` → `DP5.2` → `DP5.3` |
| `master` | `unresolved` | Cross-branch leaf-to-leaf effects depend on the concrete downstream architecture and are not expanded automatically from parent influences. |

## Validation

```sh
adhcl validate --profile source --context context.normal_processing specs/eu-gdpr
adhcl validate --profile source --context context.breach_incident specs/eu-gdpr
```

Or run `make gate` from the repository root. Running `adhcl validate` without `--context` leaves `DP4 -> FR2` and the context-scoped expectations unresolved because `context.normal_processing` and `context.breach_incident` differ on that cell.

Expected `source`-profile warnings remain visible until a downstream project tailors the specification: qualitative criteria (`incomplete_criterion`), absent realization modules (`incomplete_module_contract`), absent scenarios (`missing_leaf_scenario`), absent feedback bounds (`incomplete_feedback_contract`), unresolved parent-to-child allocations (`unresolved_refinement`), unresolved master cross-branch leaf cells (`unresolved_influence`), and unreviewed support (`support_gap`).

## Tailoring subset tips

- Copy `needs.ad.hcl`, `context.ad.hcl`, and `design.ad.hcl` as the base.
- Drop `design.transfers.ad.hcl` only if all processing stays strictly within the EEA (document the exclusion in `design.eu_gdpr.boundary` and update `design.ad.hcl`).
- Use [../../docs/tailoring-prompt.md](../../docs/tailoring-prompt.md) to add deployment-specific Member State derogations, operational criteria, module contracts, leaf cross-branch influences, scenarios, and PVs.
