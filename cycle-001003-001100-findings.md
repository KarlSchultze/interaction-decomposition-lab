# Cycle 001003-001100 findings

## Status

C-051 through C-054 are proved as standard finite cover and linear-algebra results. They organize the local inversion architecture but carry no novelty claim. Broader variants are withdrawn where coverage, positive weights, lower-ideal refinement, or the stated cost model fails.

## C-051 - finite-cover equalizer

Let {D_i} be a finite cover of a finite set P and let F(S) be the vector space of real functions on S. Define R:F(P)->direct_sum_i F(D_i) by restriction. Define delta from chart data to pairwise-overlap data by delta(g)_{ij}=g_i|D_i-intersect-D_j-g_j|D_i-intersect-D_j. Then

    0 -> F(P) --R--> direct_sum_i F(D_i) --delta--> direct_sum_{i<j} F(D_i intersect D_j)

is exact at F(P) and the chart-data term. Coverage makes R injective. The kernel of delta consists exactly of pairwise-compatible families, which glue uniquely pointwise. When the D_i are lower ideals, C-047 transports the statement through local Mobius inversion. Without coverage, R is not injective because functions supported on omitted points vanish under restriction.

## C-052 - weighted consensus contraction

Give every chart occurrence (i,x) a strictly positive weight w_ix. The repeated-observation space has weighted inner product sum_ix w_ix u_ix v_ix. Compatibility means that all occurrences of the same x have one value. Orthogonal projection replaces repeated values by their weighted mean. For every compatible truth e,

    ||Pi_E y-e||_w <= ||y-e||_w.

Local primitive errors satisfy the induced weighted-to-local norm bound for each Mobius matrix. Summing squared local bounds is sufficient, not optimal. Zero or negative weights do not define the stated inner product; those variants are excluded rather than patched with pseudonorm language.

## C-053 - lower-ideal cover refinement

A lower-ideal cover V refines U when every V_j is contained in a chosen U_r(j), both families cover the same P, and all charts use inherited orders. Restriction from global data to V equals restriction through U. Compatible gluing yields the same global function before and after refinement. By C-047, inversion on V_j equals restriction of inversion on its containing U_r(j). If the refined family does not cover P, global gluing and injectivity fail.

## C-054 - sparse compatibility certificate and baseline work

Let N=sum_i |D_i| be the number of chart occurrences. For each x choose one occurrence as representative and compare every other occurrence of x to it. This certificate uses exactly

    sum_x (multiplicity(x)-1) = N-|P|

equality comparisons and is necessary within this representative-comparison scheme. It is not claimed as a lower bound over every encoding or randomized algorithm. Direct local inversion by the comparable-pair recurrence performs one accumulation per ordered comparable pair internal to each chart, assuming those pairs are already supplied. Relation construction, storage, and communication are reported separately.

## Evidence and boundaries

The executable packet verifies exact gluing and inversion on Boolean lower-ideal covers, failure without coverage, weighted contraction with unequal positive weights, refinement agreement, and the N-|P| comparison identity. These are deterministic implementation checks. They do not establish novelty, empirical validity, statistical independence, or causality.
