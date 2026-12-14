# Source concordance

Brice Pouly, [Poisson laws and arithmetic clusters for rare multiplicative patterns](https://doi.org/10.5281/zenodo.22877400). The statement headings and source locations refer to the [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) Zenodo release. This index pairs the printed headings with TeX environments in input order. It includes 31 entries. Labels, when shown, are taken from the statement. A heading may introduce an external input, a conditional statement or a result proved in the paper. The index records their locations without assigning proof status.

Page numbers count PDF pages starting at one. File paths are relative to the root of the source ZIP. [The machine-readable index](statements.json) includes full paths and SHA-256 digests of the inclusive line spans, with LF line endings and no final newline. The `refs` field lists explicit LaTeX cross-references in the statement only. It does not describe the proof dependencies.

## `poisson_laws_arithmetic_clusters_v1_1_en.pdf`


### `poisson_laws_arithmetic_clusters_v1_1/sections/01_introduction.tex`

| Statement | PDF page | TeX lines | Heading or label |
|---|---:|---:|---|
| Theorem A | 3 | 17–24 | `Shrinking targets with a prime-source correction` |
| Theorem B | 5 | 65–77 | `A finite environment determines the cluster law` |

### `poisson_laws_arithmetic_clusters_v1_1/sections/02_tools.tex`

| Statement | PDF page | TeX lines | Heading or label |
|---|---:|---:|---|
| Lemma 2.1 | 7 | 12–19 | `Comparing intensities` |
| Theorem 2.2 | 8 | 43–50 | `Marked interface with approximate marginals` |

### `poisson_laws_arithmetic_clusters_v1_1/sections/03_L2.tex`

| Statement | PDF page | TeX lines | Heading or label |
|---|---:|---:|---|
| Theorem 3.1 | 12 | 29–42 | `Shrinking-target field on a mask` |
| Lemma 3.2 | 13 | 56–61 | `Failure of two disjoint bases` |
| Lemma 3.3 | 13 | 71–78 | `Exceptional pair cost` |
| Proposition 3.5 | 16 | 196–198 | `Prime-square obstruction below $L^2$` |
| Proposition 3.6 | 17 | 225–240 | `Correct prime intensities, but no sitewise Poisson approximation` |

### `poisson_laws_arithmetic_clusters_v1_1/sections/04_environment.tex`

| Statement | PDF page | TeX lines | Heading or label |
|---|---:|---:|---|
| Theorem 4.1 | 19 | 44–52 | `Retaining a finite prime environment` |

### `poisson_laws_arithmetic_clusters_v1_1/sections/05_lattice.tex`

| Statement | PDF page | TeX lines | Heading or label |
|---|---:|---:|---|
| Theorem 5.1 | 22 | 46–67 | `Classification for a fixed environment` |
| Corollary 5.3 | 25 | 188–196 | `One generating relation` |

### `poisson_laws_arithmetic_clusters_v1_1/sections/06_rational.tex`

| Statement | PDF page | TeX lines | Heading or label |
|---|---:|---:|---|
| Theorem 6.1 | 29 | 70–89 | `Rational resonances under Haar` |
| Lemma 6.2 | 29 | 92–112 | `Class contraction and first-active marks` |

### `poisson_laws_arithmetic_clusters_v1_1/sections/07_densities.tex`

| Statement | PDF page | TeX lines | Heading or label |
|---|---:|---:|---|
| Lemma 7.1 | 31 | 12–18 | `Uniform convolution bound` |
| Theorem 7.2 | 32 | 56–74 | `Robustness under bounded densities` |
| Proposition 7.3 | 34 | 116–124 | `Prime-coordinate density` |

### `poisson_laws_arithmetic_clusters_v1_1/sections/08_patterns.tex`

| Statement | PDF page | TeX lines | Heading or label |
|---|---:|---:|---|
| Proposition 8.2 | 35 | 60–67 | `Variable-base arithmetic profile` |
| Lemma 8.3 | 36 | 88–93 | `lem-integer-hosts` |
| Theorem 8.4 | 37 | 130–142 | `Controlled-erasure patterns` |

### `poisson_laws_arithmetic_clusters_v1_1/sections/09_motifs.tex`

| Statement | PDF page | TeX lines | Heading or label |
|---|---:|---:|---|
| Corollary 9.1 | 38 | 10–17 | `Complete dictionary field` |

### `poisson_laws_arithmetic_clusters_v1_1/sections/10_deterministic.tex`

| Statement | PDF page | TeX lines | Heading or label |
|---|---:|---:|---|
| Lemma 10.1 | 44 | 88–95 | `Factorial-moment budget` |
| Corollary 10.2 | 44 | 108–111 | `Conditional criterion for a sign sequence` |
| Proposition 10.3 | 44 | 129–140 | `Resolution-adapted factorial transfer` |
| Proposition 10.4 | 45 | 152–164 | `Finite-source resolution obstruction` |

### `poisson_laws_arithmetic_clusters_v1_1/sections/A_fenetres.tex`

| Statement | PDF page | TeX lines | Heading or label |
|---|---:|---:|---|
| Lemma A.1 | 48 | 7–13 | `Split product and fixed power` |
| Lemma A.2 | 49 | 36–46 | `Weighted defects` |

### `poisson_laws_arithmetic_clusters_v1_1/sections/B_bonferroni.tex`

| Statement | PDF page | TeX lines | Heading or label |
|---|---:|---:|---|
| Lemma B.1 | 51 | 14–23 | `Truncated transform` |
| Lemma B.2 | 52 | 96–103 | `Abundance of prime factors in the band` |

### `poisson_laws_arithmetic_clusters_v1_1/sections/D_resolution.tex`

| Statement | PDF page | TeX lines | Heading or label |
|---|---:|---:|---|
| Proposition D.1 | 57 | 39–51 | `A diameter band reduces to the endpoints` |
| Lemma D.2 | 59 | 137–146 | `Finite multivariate Bonferroni bound` |

## Reproduce the source check

Run `python3 scripts/check_sources.py` from the project root, or supply a directory containing the original ZIP and PDF files as its argument. It checks every artifact against [the pinned release](source.json), reads the TeX in memory and verifies the span digests. This is a source-integrity check. Correct interpretation of every statement still requires reading the paper.
