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

Typing task. Participants typed the same three-key sequence (1-2-2), but
now with an assigned finger for each key: the middle finger on the 1 key
and the index finger on the 2 key. Using only two fallen-into-place
fingers was meant to reduce the spatial demands of the typing task and
make it easier, so that changes in typing performance would more clearly
reflect the load from the math task.

Math task. The hard problems were changed from one-step to two-step
algebra, such as 3x + 7 = 28 and (x ÷ 4) − 2 = 6, and every answer was a
whole number. Division in the algebra problems was now written with the
÷ symbol inside parentheses instead of a slash. This matched the
notation already used in the arithmetic problems. The easy arithmetic
problems were not changed. Each math block now had 20 problems instead
of 14. Participants still worked through them in alphabetical order and
said each answer out loud, stating the letter first and then the answer.

Subjective load measure. After every block, participants completed the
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


    Error: ID
              Df Sum Sq Mean Sq F value Pr(>F)
    Residuals 56  4.796 0.08565               

    Error: ID:focus_direction
                    Df Sum Sq Mean Sq F value Pr(>F)
    focus_direction  1 0.0242 0.02422   1.505  0.225
    Residuals       56 0.9014 0.01610               

    Error: ID:math_difficulty
                    Df Sum Sq Mean Sq F value Pr(>F)    
    math_difficulty  1  7.391   7.391   247.5 <2e-16 ***
    Residuals       56  1.672   0.030                   
    ---
    Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1

    Error: ID:focus_direction:math_difficulty
                                    Df Sum Sq  Mean Sq F value Pr(>F)
    focus_direction:math_difficulty  1 0.0005 0.000537   0.028  0.867
    Residuals                       56 1.0651 0.019019               

    # Effect Size for ANOVA (Type I)

    Group                              |                       Parameter
    --------------------------------------------------------------------
    ID:focus_direction                 |                 focus_direction
    ID:math_difficulty                 |                 math_difficulty
    ID:focus_direction:math_difficulty | focus_direction:math_difficulty

    Group                              | Eta2 (partial) |       95% CI
    ------------------------------------------------------------------
    ID:focus_direction                 |           0.03 | [0.00, 1.00]
    ID:math_difficulty                 |           0.82 | [0.74, 1.00]
    ID:focus_direction:math_difficulty |       5.04e-04 | [0.00, 1.00]

    - One-sided CIs: upper bound fixed at [1.00].

#### Block Score Graph

![](README_files/figure-commonmark/Score_graph-1.png)

*Note.* Error Bars denote SE. Score is out of 14.

## Typing Task Data

### Anova for Typing Scores


    Error: ID
              Df Sum Sq Mean Sq F value Pr(>F)
    Residuals 56  33865   604.7               

    Error: ID:focus_direction
                    Df Sum Sq Mean Sq F value Pr(>F)  
    focus_direction  1  116.5  116.53   4.463 0.0391 *
    Residuals       56 1462.2   26.11                 
    ---
    Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1

    Error: ID:math_difficulty
                    Df Sum Sq Mean Sq F value Pr(>F)
    math_difficulty  1   13.3   13.27   0.388  0.536
    Residuals       56 1916.5   34.22               

    Error: ID:focus_direction:math_difficulty
                                    Df Sum Sq Mean Sq F value Pr(>F)
    focus_direction:math_difficulty  1   15.3   15.27    0.42   0.52
    Residuals                       56 2037.5   36.38               

    # Effect Size for ANOVA (Type I)

    Group                              |                       Parameter
    --------------------------------------------------------------------
    ID:focus_direction                 |                 focus_direction
    ID:math_difficulty                 |                 math_difficulty
    ID:focus_direction:math_difficulty | focus_direction:math_difficulty

    Group                              | Eta2 (partial) |       95% CI
    ------------------------------------------------------------------
    ID:focus_direction                 |           0.07 | [0.00, 1.00]
    ID:math_difficulty                 |       6.88e-03 | [0.00, 1.00]
    ID:focus_direction:math_difficulty |       7.44e-03 | [0.00, 1.00]

    - One-sided CIs: upper bound fixed at [1.00].

#### Average number of sequences typed across conditions.

![](README_files/figure-commonmark/Sequences_graph-1.png)

*Note.* Error Bars denote SE

### Average number of sequences across time


    Error: ID
              Df Sum Sq Mean Sq F value Pr(>F)
    Residuals 56  42106   751.9               

    Error: ID:block_number
                  Df Sum Sq Mean Sq F value Pr(>F)    
    block_number   5  22363    4473   96.68 <2e-16 ***
    Residuals    280  12953      46                   
    ---
    Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1

![](README_files/figure-commonmark/TimePoint_graph-1.png)

    # Effect Size for ANOVA (Type I)

    Group           |    Parameter | Eta2 (partial) |       95% CI
    --------------------------------------------------------------
    ID:block_number | block_number |           0.63 | [0.58, 1.00]

    - One-sided CIs: upper bound fixed at [1.00].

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


    Error: ID
              Df Sum Sq Mean Sq F value Pr(>F)
    Residuals 56    282   5.036               

    Error: ID:focus_direction
                    Df Sum Sq Mean Sq F value Pr(>F)
    focus_direction  1   0.02  0.0175   0.015  0.901
    Residuals       56  63.48  1.1336               

    Error: ID:math_difficulty
                    Df Sum Sq Mean Sq F value   Pr(>F)    
    math_difficulty  1 117.96  117.96   68.43 2.76e-11 ***
    Residuals       56  96.54    1.72                     
    ---
    Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1

    Error: ID:focus_direction:math_difficulty
                                    Df Sum Sq Mean Sq F value Pr(>F)
    focus_direction:math_difficulty  1   0.63  0.6316   1.044  0.311
    Residuals                       56  33.87  0.6048               

    # Effect Size for ANOVA (Type I)

    Group                              |                       Parameter
    --------------------------------------------------------------------
    ID:focus_direction                 |                 focus_direction
    ID:math_difficulty                 |                 math_difficulty
    ID:focus_direction:math_difficulty | focus_direction:math_difficulty

    Group                              | Eta2 (partial) |       95% CI
    ------------------------------------------------------------------
    ID:focus_direction                 |       2.76e-04 | [0.00, 1.00]
    ID:math_difficulty                 |           0.55 | [0.40, 1.00]
    ID:focus_direction:math_difficulty |           0.02 | [0.00, 1.00]

    - One-sided CIs: upper bound fixed at [1.00].

### Cognitive Load by Condition

![](README_files/figure-commonmark/CogLoad_graph-1.png)

**Note.** Error Bars denote SE
