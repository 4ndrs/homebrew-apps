# Tap development

Read the [issue tracker](docs/agents/issue-tracker.md), [triage labels](docs/agents/triage-labels.md) and [domain](docs/agents/domain.md) before changing packages.

- Use one implementation issue per feature branch and PR. Sign Conventional Commits with `git agent-commit`. Include `Closes #N`, behavior, checks, limitations and pending manual tests in the PR.
- Use test-first development for behavior changes. Run `ruby tools/check.rb` with Ruby 3.1 or later. Keep fixtures temporary. Document package-specific checks in the [README](README.md).
- Run PR jobs only for owner-authored branches in this repository. Review external contributions manually. Never execute PR code in the approval workflow.
- Require explicit owner authorization before merging or distributing packages. Keep release creation and tap updates separate. Use only reviewed, published assets with verified digests.
