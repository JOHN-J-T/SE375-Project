# SE375 Statapult Project
By John Thome, Roman Romero, and Caden Brungard

## Introduction
<img width="782" height="292" alt="Screenshot 2026-12-06 181738" src="https://github.com/user-attachments/assets/8e23999c-444c-4121-b0a9-6c0d566a1d6c" />

The objective of this project is to determine which Statapult settings launch the projectile closest to the assigned target distance of 95 inches. The experiment will vary selected design factors, use repeated trials, and identify the settings that produce the most consistent and accurate launch distance.

### 1. Experimental Designs

#### Design 1: Full Factorial Design
The full factorial design varies the Hook Position (A), Stop Angle (B), and Tension Pin (C). Each factor has two levels, producing eight factor combinations:

- (1)
- a
- b
- c
- ab
- ac
- bc
- abc

Each combination will be tested with three replicates, resulting in 24 observations. This is within the limit of 32 data points.

**Advantages**

- Tests every combination of the three factors.
- Provides direct estimates of individual factor effects.
- Allows all two-factor and three-factor interactions to be evaluated.
- Produces a more complete understanding of how the factors affect launch distance.

**Disadvantages**

- Requires eight combinations and 24 observations.
- Requires more setup time, physical trials, and effort.
- May provide more information than is necessary for simply reaching the target distance.

#### Design 2: Fractional Factorial Design
The fractional factorial design also varies Hook Position (A), Stop Angle (B), and Tension Pin (C), but tests only half of the eight possible combinations. Using the positive ABC generator, the four selected combinations are:

- a
- b
- c
- abc

Three replicates of these combinations produce 12 observations, which is also within the limit of 32 data points.

**Advantages**

- Requires fewer trials than the full factorial design.
- Saves setup time and testing effort.
- Efficiently screens factors to identify combinations worth investigating further.
- Provides an average launch distance for each tested combination.

**Disadvantages**

- Does not test every possible combination.
- Could miss the combination that produces the distance closest to the target.
- Aliasing occurs between the main effects and interactions:
  - A is aliased with BC.
  - B is aliased with AC.
  - C is aliased with AB.
- It is not possible to determine whether an observed effect is caused solely by a main factor or by an aliased interaction.

#### Recommendation
The fractional factorial design is recommended. It efficiently evaluates the most relevant factor combinations while reducing the number of trials. Because the primary objective is to identify settings that reach the 95-inch target efficiently, the fractional design provides enough information for screening without requiring all combinations to be tested.

Each fractional-factorial combination will be compared using its average launch distance. The combination with the closest average to 95 inches will indicate the factor settings that should be investigated further.

### 2. Factors and Levels
The experiment will vary Hook Position, Stop Angle, and Tension Pin.

| Factor | Low Level | High Level |
|---|---:|---:|
| Hook Position | #5 | #1 |
| Stop Angle | #6 | #3 |
| Tension Pin | #4 | #1 |

#### Hook Position
Hook Position is a factor because it changes the mechanical advantage of the Statapult and may alter the force applied to the projectile.

- **Low level:** #5
- **High level:** #1
- These positions represent the extremes and should produce a large difference in mechanism behavior.

#### Stop Angle
Stop Angle changes the position at which the launch arm stops, altering the projectile's trajectory and launch distance.

- **Low level:** #6
- **High level:** #3
- Position #6 allows the arm to travel the farthest. Positions #1 and #2 were excluded because they stop the arm too early in its trajectory.

#### Tension Pin
Tension Pin changes the tension in the launch string and therefore affects the force applied to the projectile.

- **Low level:** #4
- **High level:** #1
- These positions represent the extremes and provide the greatest difference in tension.

### 3. Fractional-Factorial Factor Combinations
The four tested combinations are:

| Combination | Hook Position | Stop Angle | Tension Pin |
|---|---:|---:|---:|
| a | #1 | #6 | #4 |
| b | #5 | #3 | #4 |
| c | #5 | #6 | #1 |
| abc | #1 | #3 | #1 |

### 4. Fixed Factors
The factors not varied in the fractional factorial design will be held constant.

#### Arm Angle
The arm will be set to 0 degrees and pulled back as far as possible. This position should generate the greatest force and launch the projectile the farthest.

#### Projectile Type
The hollow ball will be used for all trials. Because it is lighter than the other available projectiles, it may travel farther under the same launch conditions.

## Testing
The four fractional-factorial combinations will be tested with three replicates each. This gives 12 total observations.

Before testing begins, the Hook Position, Stop Angle, Tension Pin, Arm Angle, and projectile type will be checked for each trial. Launch distance will be measured consistently and recorded. The launch mechanism will be returned to the fixed starting position for every trial.

The average launch distance for each factor combination will be calculated and compared with the 95-inch target distance. This comparison will identify which combination most closely reaches the target and indicate which factor settings should be examined in future trials.

## Testing Results

### Testing Results

| Random Order | Run | Hook Position | Stop Angle | Tension Pin | Observation |
|---:|:---:|:---:|:---:|:---:|---:|
| 1 | c | #5 | #6 | #1 | 134 in |
| 2 | b | #5 | #3 | #4 | 73 in |
| 3 | abc | #1 | #3 | #1 | 169 in |
| 4 | b | #5 | #3 | #4 | 70 in |
| 5 | b | #5 | #3 | #4 | 69 in |
| 6 | a | #1 | #6 | #4 | 69 in |
| 7 | a | #1 | #6 | #4 | 70 in |
| 8 | c | #5 | #6 | #1 | 135 in |
| 9 | abc | #1 | #3 | #1 | 175 in |
| 10 | abc | #1 | #3 | #1 | 173 in |
| 11 | a | #1 | #6 | #4 | 77 in |
| 12 | c | #5 | #6 | #1 | 139 in |

<img width="805" height="502" alt="Screenshot 2026-12-07 101522" src="https://github.com/user-attachments/assets/f53024b1-b6f5-4ece-9786-bcdfac818468" />


As seen for the table provided above, we did not reach our exact target distance, however, we were able to shoot below and above our target distance which we can use code to analyze and bracket until we reach 95 inches.

## Linear Regression
A linear regression model was fitted to estimate how changing each factor affected launch distance.

The regression output is:

<img width="563" height="344" alt="Screenshot 2026-12-07 100449" src="https://github.com/user-attachments/assets/bc6686ea-09c7-441d-8e95-1d7760b85fed" />

where:

(A) = coded Hook Position

(B) = coded Stop Angle

(C) = coded Tension Pin

(\hat{y}) = predicted launch distance in inches

The factors were coded as -1 and +1. For coded variables, the estimated effect of changing from the low setting to the high setting is twice the coefficient.

Factor	Setting Change	Estimated Effect

Hook Position (A)	#5 → #1	+18.83 inches

Stop Angle (B)	#6 → #3	+17.50 inches

Tension Pin (C)	#4 → #1	+82.83 inches

Changing Hook Position from #5 to #1 increased the estimated distance by 18.83 inches. Changing Stop Angle from #6 to #3 increased the estimated distance by 17.50 inches. Changing Tension Pin from #4 to #1 increased the estimated distance by 82.83 inches.

Tension had approximately 4.4 times the estimated effect of Hook Position and 4.7 times the estimated effect of Stop Angle.

## ANOVA
<img width="581" height="146" alt="Screenshot 2026-12-07 100507" src="https://github.com/user-attachments/assets/c4c7e491-635b-453c-89ef-74e36a59bdc0" />


ANOVA was used to determine whether the estimated factor effects were statistically significant.

For each factor:

The null hypothesis states that the factor effect equals zero.
The alternative hypothesis states that the factor effect does not equal zero.
At a significance level of (\alpha=0.05):

Factor	F-value	P-value	Decision
| Factor | F-value | P-value | Decision |
|---|---:|---:|---|
| Hook Position (A) | 107.30 | \(6.52\times10^{-6}\) | Reject \(H_0\) |
| Stop Angle (B) | 92.65 | \(1.13\times10^{-5}\) | Reject \(H_0\) |
| Tension Pin (C) | 2075.71 | \(5.95\times10^{-11}\) | Reject \(H_0\) |

All three p-values were below 0.05. Therefore, Hook Position, Stop Angle, and Tension Pin each had a statistically significant effect on launch distance.

Tension Pin had the largest F-value, providing the strongest statistical evidence of an effect.

## Percentage Contribution

<img width="830" height="527" alt="Screenshot 2026-12-07 101454" src="https://github.com/user-attachments/assets/d7733d9e-3d8c-446a-bfb6-6e6753f744aa" />

Source	Percentage Contribution

Tension Pin	90.89%

Hook Position	4.70%

Stop Angle	4.06%

Residual Error	0.35%

Although all three factor effects were statistically significant, they were not equally important. The tension-associated effect accounted for approximately 90.89% of the observed variation in projectile distance.

Therefore, Tension Pin was the strongest candidate for further investigation during the targeting phase.

## Regression Model Fit
<img width="548" height="56" alt="Screenshot 2026-12-07 101742" src="https://github.com/user-attachments/assets/dbbe75d3-4016-41db-a1b4-10634f72ce01" />


The regression model explained 99.65% of the observed variation in distance, and the residual standard error was 3.149 inches.

However, the model fits the means of the four tested treatment combinations. A high (R^2) does not guarantee accurate predictions for untested combinations or intermediate settings.

## Results by Treatment Combination
Combination	Hook Position	Stop Angle	Tension Pin	Average Distance

| Factors | Hook Position | Stop Angle | Tension Pin | Average |
|:--:|:---:|:---:|:---:|:---:|
| a |	#1	| #6	|#4	|72 inches|
| b |	#5	| #3	| #4 |70.67 inches|
| c	| #5	| #6	| #1 |136 inches|
|abc| #1 |	#3	| #1	|172.33 inches|

Treatment a produced an average distance of 72 inches. It was 23 inches away from the 95-inch target.

## Discussion
All three estimated effects were statistically significant at (\alpha=0.05).

Changing Hook Position from #5 to #1 was associated with an estimated 18.83-inch increase in distance.

Changing Stop Angle from #6 to #3 was associated with an estimated 17.50-inch increase in distance.

Changing Tension Pin from #4 to #1 was associated with an estimated 82.83-inch increase in distance.

The tension-associated effect accounted for 90.89% of the observed variation.

The regression model explained 99.65% of the observed variation.

## Targeting Recommendation

Tension Pin should be prioritized during the targeting phase because it demonstrated the largest estimated effect on projectile distance.

A targeting experiment should begin with treatment a:

Variable	Recommended Starting Setting

Hook Position	#1

Stop Angle	#6

Tension Pin	#4

Hook Position and Stop Angle should remain constant while intermediate Tension Pin settings are investigated.

Treatment a produced an average distance of 72 inches, so it was 23 inches away from the 95-inch target. The proposed follow-up experiment is intended to identify an intermediate setting that reaches or more closely approaches 95 inches. It is not guaranteed that an intermediate setting will hit the target exactly.

Aliasing Limitation
Because the experiment was a (2^{3-1}) fractional factorial design, the main effects were confounded with two-factor interactions:

Main Effect	Aliased Interaction

A: Hook Position	BC: Stop Angle × Tension Pin

B: Stop Angle	AC: Hook Position × Tension Pin

C: Tension Pin	AB: Hook Position × Stop Angle

Therefore, it cannot be determined whether an observed effect was caused solely by a main factor or by an aliased interaction.

The 90.89% tension-associated contribution could be attributed to Tension Pin, the Hook × Stop interaction, or a combination of both.

This recommendation assumes that two-factor interactions are relatively small compared with the main effects. Further experimentation is needed to separate the main effects from the two-factor interactions.

## Conclusion
The Statapult screening experiment showed that Hook Position, Stop Angle, and Tension Pin significantly affected projectile distance. The estimated effects from changing the low setting to the high setting were 18.83 inches for Hook Position, 17.50 inches for Stop Angle, and 82.83 inches for Tension Pin.

Tension Pin had the largest estimated effect and accounted for 90.89% of the observed variation. The regression model explained 99.65% of the observed variation and had a residual standard error of 3.149 inches.

Treatment a—with Hook Position #1, Stop Angle #6, and Tension Pin #4—produced an average launch distance of 72 inches. This was 23 inches from the 95-inch target and was the closest tested treatment identified in the analysis.

Therefore, Tension Pin should be prioritized in the targeting phase. A follow-up experiment should hold Tension Pin constant at its high value while testing intermediate Hook Position and Stop Angle settings. Additional experimentation would also help resolve the confounding between the main effects and two-factor interactions.

## Retesting Results

Following the screening phase, the group utilized the results of the linear regression and ANOVA to guide factor selection during the targeting phase. All three estimated factor effects were statistically significant at a significance level of 0.05. The tension pin demonstrated the largest estimated effect on projectile distance at 82.83 inches, accounting for approximately 90.89% of the total observed variation. Hook position and stop angle demonstrated smaller estimated effects of 18.83 inches and 17.50 inches, respectively.

Based on these findings, the group selected tension pin #1, stop angle #4, and hook position #2. The tension pin was maintained at a fixed setting due to its substantial estimated influence on projectile distance, while intermediate settings for hook position and stop angle were selected to make smaller adjustments to the projectile's travel distance.

The selected treatment combination successfully produced a distance of approximately 95 inches across three trials, demonstrating preliminary evidence of accuracy, precision, and repeatability. These results demonstrate the practical usefulness of the fractional factorial screening experiment in guiding factor selection during the targeting phase.

Although the fractional factorial design contained confounded effects and did not directly predict the performance of intermediate factor settings, the statistical analysis provided a foundation for informed engineering judgment. Subsequent experimental trials supported the effectiveness of the selected configuration.

## Appendix: R Code

# Linear regression
model <- lm(Distance ~ A + B + C, data = df_effects)
summary(model)

# Estimated low-to-high effects
effects <- 2 * coef(model)[c("A", "B", "C")]
effects
R
# ANOVA
anova_model <- aov(Distance ~ A + B + C, data = df_effects)
summary(anova_model)
R
# Percentage contribution
anova_table <- anova(model)

contribution <- data.frame(
  Term = rownames(anova_table),
  Sum_Sq = anova_table[["Sum Sq"]],
  Contribution_Percent =
    100 * anova_table[["Sum Sq"]] / sum(anova_table[["Sum Sq"]])
)

contribution





