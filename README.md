
# Example: GitLab CI Pipeline Multiplexer

This repository provides a minimal, self-contained example of the **GitLab CI multiplexer pattern** described in the blog post _“A Pattern for Multiple GitLab CI Pipelines”_.
It demonstrates how to structure a project with:

- One **parent** `.gitlab-ci.yml` file that acts as a multiplexer
- Several **child pipelines** defined under `.gitlab/ci/`
- A small set of **operational tasks** implemented as Bash scripts under `.gitlab/scripts/`
- **ytt** templating to inject parameters into child pipelines
- GitLab “Run pipeline” inputs that let the user choose which pipeline to execute

This is not intended to represent a real system, only to illustrate the pattern.

---

## Project Structure

```
.gitlab-ci.yml          # Parent multiplexer pipeline
.gitlab/ci/
  data-quality.yml      # Child pipeline: data quality checks
  render-report.yml     # Child pipeline: report generation
  sync-assets.yml       # Child pipeline: asset syncing
.gitlab/scripts/
  data-quality.sh       # Implementation of data-quality task
  render-report.sh      # Implementation of report-render task
  sync-assets.sh        # Implementation of asset-sync task
```

---

## How It Works

### 1. The Parent Pipeline (Multiplexer)

The root `.gitlab-ci.yml` does not perform operational work.
Instead, it:

1. Accepts **pipeline selection** inputs (`PIPELINE`, `TARGET_ENV`)
2. Uses **ytt** to render the appropriate child pipeline
3. Triggers that generated pipeline as a downstream pipeline

This lets a single repository expose multiple operational pipelines from one entrypoint.

### 2. Child Pipelines

Each child pipeline is a small, focused YAML file representing a single task.
They:

- Accept parameters rendered by `ytt`
- Define their own stages, variables, and job(s)
- Call into a matching Bash script in `.gitlab/scripts/`

### 3. Scripts

The scripts are written in a clean, strict Bash style (`set -euo pipefail`, `getopts`, `main`, subshell with `set -x`), and simulate basic operations such as:

- Validating data
- Rendering a report
- Syncing assets

They are intentionally simple placeholders.

---

## Running the Pipelines

From the GitLab UI:

1. Click **Run pipeline**
2. Choose one of:
   - `data-quality`
   - `render-report`
   - `sync-assets`
3. Choose an environment (`dev` or `prod`)
4. Run the pipeline

The parent pipeline will:

- Render the corresponding child pipeline
- Pass the selected values to it
- Trigger the child as a downstream pipeline
- Execute the appropriate Bash script

---

## Requirements

To execute this repository in CI, you need:

- GitLab CI
- The Carvel `ytt` command available in the parent job (the example installs it at runtime)
- Runners capable of executing simple Alpine-based jobs

Locally, you can run the scripts directly:

```bash
./.gitlab/scripts/data-quality.sh -e dev
./.gitlab/scripts/render-report.sh -e dev
./.gitlab/scripts/sync-assets.sh -e dev
```

---

## License

MIT.
