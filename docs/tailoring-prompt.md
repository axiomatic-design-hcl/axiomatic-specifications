# Tailoring prompt template

Copy the prompt below and attach the `.ad.hcl` files you selected from `specs/`.

```text
You are finishing a RequirementsHCL (`requirements_hcl/core/1`) specification for a concrete software system.

Inputs attached:
- Selected `.ad.hcl` files from `axiomatic-specifications`.
- System description, architecture constraints, and operating context below.

System context:
<Describe your product, users, data types, jurisdiction, traffic/workload, and fixed technology choices.>

Tasks:
1. Keep every retained upstream `source`, `need`, `constraint`, `fr`, `dp`, and `influence` faithful to its source citations. Do not remove a requirement without listing it under explicit exclusions with a rationale.
2. Replace `proposed` or missing operating premises (`assumption`, `context`, `workload`) with concrete values for this system.
3. Add measurable operational `criterion` predicates (`metric`, `op`, `value`, `unit`) where your system supplies targets. Keep qualitative statutory criteria alongside them; mark new targets with `origin = "user"` or `origin = "proposed"`, never `origin = "source"`.
4. Refine or select DPs for each active branch. Keep any unresolved coupling explicit in `coupling` blocks; explain how your choices resolve or bound residual cycles.
5. Add logical realization `module` contracts, `state` ownership on leaf DPs, runtime `flow` sequences (with bounded `loop` blocks where needed), acceptance `scenario` blocks, and stack-specific `pv` blocks.
6. Run `adhcl validate --profile architecture <target-dir>` and fix structural errors without inventing ungrounded facts or weakening requirements. Report every remaining warning and unknown.
```
