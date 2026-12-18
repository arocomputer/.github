# Aro's defaults

GitHub uses these files in any arocomputer repository that doesn't have its own:

- [SECURITY.md](SECURITY.md): how to report a vulnerability.
- [CONTRIBUTING.md](CONTRIBUTING.md): what a pull request needs.
- [pull_request_template.md](pull_request_template.md) and
  [ISSUE_TEMPLATE/](ISSUE_TEMPLATE): the forms for pull requests and issues.

A repository's own file always wins, so a project with something specific to
say, such as Ask's security notes, keeps its own. Shared workflows live in
[arocomputer/actions](https://github.com/arocomputer/actions).

[rulesets/](rulesets) records the rulesets the organization applies to every
repository: `main` can't be deleted or force-pushed (`default.json`), Ask, Ai,
Diffuse and update must pass workflow lint and the secret scan (`guard.json`),
and release tags can't be moved or deleted (`tags.json`). A repository's own
rules for `main` live in that repository. Editing the JSON changes nothing on
GitHub; after changing a ruleset there, update its file and run
`sh rulesets/check.sh`, which compares the two.
