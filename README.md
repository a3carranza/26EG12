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
  η²<sub>p</sub> = .01 \#### Average number of sequences typed across
  conditions.

![](README_files/figure-commonmark/Sequences_graph-1.png)

*Note.* Error Bars denote SE

### Average number of sequences across time

| Effect       |  df | df (error) |     F |       p | Partial η² |
|:-------------|----:|-----------:|------:|--------:|-----------:|
| block_number |   5 |        280 | 96.68 | \< .001 |       0.63 |

- **block_number:** *F*(5, 280) = 96.68, *p* \< .001, η²<sub>p</sub> =
  .63

![](README_files/figure-commonmark/TimePoint_graph-1.png)

*Note.* Error Bars denote SE

#### Tukey-Adjusted Pairwise Comparisons of Sequence Counts Across Blocks

``` r
print(TukeyTableTime)
```

     contrast                        estimate       SE  df t.ratio p.value
     block_number0 - block_number1  14.350877 1.274056 280  11.264  <.0001
     block_number0 - block_number2  10.754386 1.274056 280   8.441  <.0001
     block_number0 - block_number3   7.859649 1.274056 280   6.169  <.0001
     block_number0 - block_number4   6.736842 1.274056 280   5.288  <.0001
     block_number0 - block_number5 -10.350877 1.274056 280  -8.124  <.0001
     block_number1 - block_number2  -3.596491 1.274056 280  -2.823  0.0568
     block_number1 - block_number3  -6.491228 1.274056 280  -5.095  <.0001
     block_number1 - block_number4  -7.614035 1.274056 280  -5.976  <.0001
     block_number1 - block_number5 -24.701754 1.274056 280 -19.388  <.0001
     block_number2 - block_number3  -2.894737 1.274056 280  -2.272  0.2091
     block_number2 - block_number4  -4.017544 1.274056 280  -3.153  0.0219
     block_number2 - block_number5 -21.105263 1.274056 280 -16.565  <.0001
     block_number3 - block_number4  -1.122807 1.274056 280  -0.881  0.9508
     block_number3 - block_number5 -18.210526 1.274056 280 -14.293  <.0001
     block_number4 - block_number5 -17.087719 1.274056 280 -13.412  <.0001

    P value adjustment: tukey method for comparing a family of 6 estimates 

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
