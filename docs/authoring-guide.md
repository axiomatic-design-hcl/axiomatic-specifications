# Authoring guide

This repository stores stack-agnostic `requirements_hcl/core/1` specifications.

## Rules

1. **No process variables (`pv`).** Leave out `pv` blocks, concrete cloud resources, frameworks, databases, and vendor-specific bindings.
2. **Trace to an authoritative source.** Declare each source in a `source` block and cite it with `cites`. Retain original requirement IDs or article references in `alias` or `source`.
3. **Keep qualitative requirements qualitative.** Do not invent numeric thresholds, SLAs, or probabilities that the official source does not state. Record qualitative criteria in `statement` and reserve `metric`/`op`/`value` triples for limits stated by the source.
4. **Stay honest about coupling and unknowns.** Map `effect = "material"` only with a causal `mechanism`, `effect = "none"` only with a justified `because`, and `effect = "unknown"` when the effect depends on context or missing evidence. Do not force a diagonal matrix.
5. **Document residual coupling.** When requirements and mechanisms mutually constrain each other, record a `coupling` block with `scope`, `affects`, `reason`, and `residual_risk`.
6. **Split by zigzag branch.** Keep each branch's child FRs, DPs, influences, and expectations in one `design.<branch>.ad.hcl` file. Put cross-branch influences in the nearest common parent (`design.ad.hcl`).

## Recommended files per specification

| File | Contents |
|---|---|
| `needs.ad.hcl` | `stakeholder`, `need`, and `constraint` blocks |
| `context.ad.hcl` | `assumption`, `context`, and `workload` blocks |
| `design.ad.hcl` | `source` blocks, single `design` root, top-level FRs/DPs, cross-branch influences, `coupling`, and `expect` |
| `design.<branch>.ad.hcl` | Child FRs, DPs, influences, and expectations for one parent DP |
| `README.md` | Scope, exclusions, official source, coupling summary, and tailoring notes |

## Validation profile

Use `source` profile for repository checks because standard specifications intentionally omit PVs, realization modules, and implementation scenarios:

```sh
adhcl validate --profile source specs/<spec-name>
```

Warnings such as `incomplete_criterion`, `incomplete_module_contract`, `missing_leaf_scenario`, `incomplete_feedback_contract`, and `support_gap` are expected until a downstream project tailors the specification. Zero errors are required.
