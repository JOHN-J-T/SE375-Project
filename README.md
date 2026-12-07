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

