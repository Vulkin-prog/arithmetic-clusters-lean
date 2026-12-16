# Poisson laws and arithmetic clusters for rare multiplicative patterns

Lean 4 project for Brice Pouly’s [paper on Zenodo](https://doi.org/10.5281/zenodo.22877400). The target is a single Palomar record covering this paper.

**Strengthening of Proposition D.1.** The even diameter band of the run-start expansion is a difference of two boundary values. Its absolute value is at most $1/4$, with equality for a four-sign word. The [mathematical notes](docs/findings.md) specify the result and the remaining work. The [Lean file](ArithmeticClusters.lean) uses [Lean 4.37.0](lean-toolchain) with [Mathlib at the stable release](lake-manifest.json).

## Checking the library

On a fresh checkout with Elan and Python 3.11 or newer, run

```sh
lake exe cache get
lake build
python3 scripts/axioms.py --check
```

The [axiom inventory](docs/axioms.json) reports the dependencies of 18 named declarations. The [validation record](docs/validation.json) includes the source digests. This is a partial formalization. It has no registry decision.

The [concordance](docs/concordance.md) and [source manifest](docs/source.json) identify the edition. Use `python3 scripts/check_sources.py` to verify the [indexed passages](docs/statements.json) against the original files.

Software is licensed under [Apache-2.0](LICENSE). The paper and its headings retain [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). OpenAI Codex (GPT-6) prepared the index, Lean code and project files at the author’s request.
