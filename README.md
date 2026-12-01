# Typing Task: Experiment 2


# Overview

Experiment 2 was the third version of the paradigm, after the pilot
study and Experiment 1. It kept the same 2 × 2 within-subjects factorial
design. The first independent variable was Task Instruction:
participants were told to prioritize either the math task or the typing
task. The second was Cognitive Load: the math problems were either easy
or hard. In every condition, participants did both tasks at the same
time, and the experiment was again run online. The changes from
Experiment 1 are described below.

Math task: The hard problems were changed from one-step to two-step
algebra, such as 3x + 7 = 28 and (x ÷ 4) − 2 = 6. Division in the
algebra problems was now written with the ÷ symbol inside parentheses
instead of a slash. This matched the notation already used in the
arithmetic problems. Each math block now had 20 problems instead of 14.
Participants still worked through them in alphabetical order and said
each answer out loud, stating the letter first and then the answer.

Subjective load measure: After every block, participants completed the
Paas (1992) cognitive load scale. This is a 9-point Likert scale on
which participants rated how much mental effort solving the math
problems took, from 1 (very, very low mental effort) to 9 (very, very
high mental effort). The scale was a self-report check on whether the
load manipulation worked, and it gave a benchmark for comparing typing
performance against.

## Demographics

Collected: 98

*Removed:* 41

39 for non-compliance in math sections, 2 for corrupted data

**Total Participants Analyzed:** 57

    Mean Age: 20.17544 

    Female: 49 

## Math Problem Data

### Anova results

#### Block Score

| Effect                            |  df | df (error) |      F |       p | Partial η² |
|:----------------------------------|----:|-----------:|-------:|--------:|-----------:|
| focus_direction                   |   1 |         56 |   1.50 |    .225 |       0.03 |
| math_difficulty                   |   1 |         56 | 247.49 | \< .001 |       0.82 |
| focus_direction × math_difficulty |   1 |         56 |   0.03 |    .867 |       0.00 |

- **focus_direction:** *F*(1, 56) = 1.50, *p* = .225, η²<sub>p</sub> =
  .03
- **math_difficulty:** *F*(1, 56) = 247.49, *p* \< .001, η²<sub>p</sub>
  = .82
- **focus_direction × math_difficulty:** *F*(1, 56) = 0.03, *p* = .867,
  η²<sub>p</sub> = .00

#### Block Score Graph

![](README_files/figure-commonmark/Score_graph-1.png)

*Note.* Error Bars denote SE. Score is out of 20.

## Typing Task Data

### Anova for Typing Scores

| Effect                            |  df | df (error) |    F |    p | Partial η² |
|:----------------------------------|----:|-----------:|-----:|-----:|-----------:|
| focus_direction                   |   1 |         56 | 4.46 | .039 |       0.07 |
| math_difficulty                   |   1 |         56 | 0.39 | .536 |       0.01 |
| focus_direction × math_difficulty |   1 |         56 | 0.42 | .520 |       0.01 |

- **focus_direction:** *F*(1, 56) = 4.46, *p* = .039, η²<sub>p</sub> =
  .07
- **math_difficulty:** *F*(1, 56) = 0.39, *p* = .536, η²<sub>p</sub> =
  .01
- **focus_direction × math_difficulty:** *F*(1, 56) = 0.42, *p* = .520,
  η²<sub>p</sub> = .01

#### Average number of sequences typed across conditions.

![](README_files/figure-commonmark/Sequences_graph-1.png)

*Note.* Error Bars denote SE

### Average number of sequences across time

Mauchly’s test indicated a violation of sphericity, *W* = 0.10, *p* \<
.001, so Greenhouse–Geisser corrected values are reported (ε = .47)

| Effect       |   df | df (error) |     F |       p | Partial η² |
|:-------------|-----:|-----------:|------:|--------:|-----------:|
| block_number | 2.37 |     132.55 | 96.68 | \< .001 |       0.63 |

- **block_number:** *F*(2.37, 132.55) = 96.68, *p* \< .001,
  η²<sub>p</sub> = .63

![](README_files/figure-commonmark/Time_point_graph-1.png)

*Note.* Error Bars denote SE

**Pairwise t-tests were conducted across the 6 time-points, with
p-values adjusted using the Holm–Bonferroni method to maintain a
familywise error rate of .05**

| group1   | group2  | statistic |  df | p.adj | p.adj.signif |
|:---------|:--------|----------:|----:|------:|:-------------|
| Baseline | Block 1 |     9.380 |  56 | 0.000 | \*\*\*\*     |
| Baseline | Block 2 |     6.886 |  56 | 0.000 | \*\*\*\*     |
| Baseline | Block 3 |     4.956 |  56 | 0.000 | \*\*\*\*     |
| Baseline | Block 4 |     3.980 |  56 | 0.000 | \*\*\*       |
| Baseline | Post    |   -10.626 |  56 | 0.000 | \*\*\*\*     |
| Block 1  | Block 2 |    -4.389 |  56 | 0.000 | \*\*\*       |
| Block 1  | Block 3 |    -6.963 |  56 | 0.000 | \*\*\*\*     |
| Block 1  | Block 4 |    -6.753 |  56 | 0.000 | \*\*\*\*     |
| Block 1  | Post    |   -16.535 |  56 | 0.000 | \*\*\*\*     |
| Block 2  | Block 3 |    -4.258 |  56 | 0.000 | \*\*\*       |
| Block 2  | Block 4 |    -4.797 |  56 | 0.000 | \*\*\*\*     |
| Block 2  | Post    |   -14.444 |  56 | 0.000 | \*\*\*\*     |
| Block 3  | Block 4 |    -1.565 |  56 | 0.123 | ns           |
| Block 3  | Post    |   -12.891 |  56 | 0.000 | \*\*\*\*     |
| Block 4  | Post    |   -11.059 |  56 | 0.000 | \*\*\*\*     |

## Cognitive Load

| Effect                            |  df | df (error) |     F |       p | Partial η² |
|:----------------------------------|----:|-----------:|------:|--------:|-----------:|
| focus_direction                   |   1 |         56 |  0.02 |    .901 |       0.00 |
| math_difficulty                   |   1 |         56 | 68.43 | \< .001 |       0.55 |
| focus_direction × math_difficulty |   1 |         56 |  1.04 |    .311 |       0.02 |

- **focus_direction:** *F*(1, 56) = 0.02, *p* = .901, η²<sub>p</sub> =
  .00
- **math_difficulty:** *F*(1, 56) = 68.43, *p* \< .001, η²<sub>p</sub> =
  .55
- **focus_direction × math_difficulty:** *F*(1, 56) = 1.04, *p* = .311,
  η²<sub>p</sub> = .02

### Cognitive Load by Condition

![](README_files/figure-commonmark/CogLoad_graph-1.png)

**Note.** Error Bars denote SE
