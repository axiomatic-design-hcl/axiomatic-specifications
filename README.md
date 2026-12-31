# Axiomatic Specifications

Standard specifications and regulatory requirements written in RequirementsHCL (`.ad.hcl`, `requirements_hcl/core/1`).

Each specification captures:

- **Stakeholders & Customer Needs** (`stakeholder`, `need`)
- **Constraints** (`constraint`)
- **Operating premises** (`assumption`, `context`, `workload`)
- **Functional Requirements & criteria** (`fr`, `criterion`)
- **Design Parameters & causal influences** (`dp`, `influence`, `cells`, `expect`, `coupling`)

Process variables (`pv`), concrete infrastructure bindings, software modules, and stack-specific implementation details are intentionally omitted. They belong in downstream project repositories after selecting a specification and tailoring it to a specific system.

## Workflow

1. Pull this repository.
2. Pick a specification directory under `specs/` (or copy the relevant branch `.ad.hcl` files).
3. Give the selected `.ad.hcl` files and [docs/tailoring-prompt.md](docs/tailoring-prompt.md) to an LLM to finish the model for your use case (operational targets, chosen DPs, modules, flows, scenarios, and PVs).
4. Validate with [`adhcl`](https://github.com/axiomatic-design-hcl/adhcl):

```sh
make gate
# or directly:
adhcl validate --profile source specs/<spec-name>
```

Render an HTML review report with:

```sh
make diagram
```

Output HTML files are written to `build/` (add `build/` to local ignore or remove generated output before committing).

## Specifications

| Directory | Source | Status |
|---|---|---|
| [`specs/eu-gdpr/`](specs/eu-gdpr/README.md) | [Regulation (EU) 2016/679 (GDPR)](https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:32016R0679) | Reference `.ad.hcl` (`source` profile, no PVs) |

## Repository layout

| Path | Contents |
|---|---|
| `specs/<name>/` | One reusable specification split by domain branch |
| `docs/authoring-guide.md` | Rules for adding new standard `.ad.hcl` specifications |
| `docs/tailoring-prompt.md` | Prompt template for tailoring a spec with an LLM |
| `Makefile` | Local validation (`make gate`, `make validate`) and HTML rendering (`make diagram`) |

## License

Licensed under the Apache License, Version 2.0. See [LICENSE](LICENSE).
