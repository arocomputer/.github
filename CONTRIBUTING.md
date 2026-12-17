# Contributing

Thanks for helping. Each project's README and AGENTS.md say how to build and
check it; this is what every Aro project asks of a change.

- **Keep it small.** A change that makes the project simpler is welcome; one
  that adds a moving part, a dependency or an option needs a strong reason.
  For anything large, open an issue first so we can agree on the shape.
- **Run the checks** the README names before you open a pull request; CI runs
  the same ones. Say in the pull request what you ran and what you couldn't.
- **Test behavior.** A behavior change comes with one focused test for it.
- **Keep the docs true.** A user-visible change updates the docs it touches,
  and the changelog where the project keeps one.
- **Keep secrets out.** Never commit credentials, tokens or personal data, even
  in tests: every repository scans its whole history for them.

To report a problem, say what you ran, what you expected and what happened,
with the version and your operating system. Redact private paths and anything
sensitive first. Report security issues privately, as [SECURITY.md](SECURITY.md)
describes.

By contributing, you agree that your work is licensed under the project's
license.
