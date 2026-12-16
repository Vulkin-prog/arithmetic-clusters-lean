# Research log

## Proposition D.1. Signed contribution from a diameter band

[Zenodo 22877400](https://doi.org/10.5281/zenodo.22877400) · `poisson_laws_arithmetic_clusters_v1_1/sections/D_resolution.tex`, lines 39–51 (PDF p. 57)

[`even_projection`](../ArithmeticClusters.lean#L27) · [`interior_identity`](../ArithmeticClusters.lean#L54) · [`placements`](../ArithmeticClusters.lean#L94) · [`contribution`](../ArithmeticClusters.lean#L104) · [`band_bound`](../ArithmeticClusters.lean#L128) · [`sharp`](../ArithmeticClusters.lean#L134) · [`exchange`](../ArithmeticClusters.lean#L145) · [`average_bound`](../ArithmeticClusters.lean#L151)

Use the parametrization $L=m+3$. Every support of diameter $L-1$ in the word of length $L+1$ contains both endpoints of its span. Its left endpoint is zero or one. For either placement the interior is indexed by $0,\ldots,m$ and its chosen subset must be even. The definition `band` sums these two contributions with signs minus and plus, respectively, and factor $2^{-L}$ as in the even word spectrum of Appendix D. It concerns the selected Fourier terms and can be negative.

For $f_i=\pm1$ the even-subset sum equals

$$
\frac12\left(\prod_i(1+f_i)+\prod_i(1-f_i)\right).
$$

With $m+1$ interior sites this is $2^m$ precisely when all their signs agree, and zero otherwise. Thus the two placements contribute $(G_L(n+1)-G_L(n))/8$. Summing over $H$ starts gives Proposition D.1, including $H=0$.

The sharp example uses $L=3$, $H=1$ and the word $(+,+,+,-)$. The contribution is $-1/4$. The identity `exchange` swaps the two finite summation ranges, so the absolute sum over $X$ consecutive origins is at most $\min(X,H)/4$. Dividing by $X>0$ improves the uniform-origin bound when $H>X$.

## Remaining work

This proof concerns the diameter band in the signed expansion. It does not assert that other bands are small. The probabilistic comparison and the arithmetic cluster laws remain open.

See the [source concordance](concordance.md) for the other statements. The count of named Lean declarations is independent of the number of numbered results in the article.
