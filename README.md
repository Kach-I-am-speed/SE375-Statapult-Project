# SE375 Project Example
The purpose of this document is to provide an example readme file for an SE375 Final Project. This is a short introduction paragraph.
\
\
########################################################################################
# Table of Contents
1. #### Problem Definition :rocket:
2. #### Project Goal :goal_net:
3. #### Design
4. #### Data Inspection
5. #### ANOVA
6. #### ANOVA Analysis
7. #### Regression
8. #### Regression Analysis
9. #### Assumptions Check
10. #### Testing Results and Final Verification Test
11. #### Conclusion and Recommendation :checkered_flag:
\
\
########################################################################################
# Problem Definition
For this project we are studying the effects of different factors on the Statapult. Our goal distance was approximately 20 inches. 

The experimental design we chose was a full factorial experiment testing the Hook position, Stop Angle Pin position, and Projectile type. We held the tension pin variable at fixed position 4, which was the lowest tension level we deemed adequate to reach around 20 inches in distance. We chose a full factorial to ensure full data replication and completeness accounting for all variables within our 32 shot limit.

Here's an example Table. 
##### Table 1. Factors and Low/High Settings

|            | Low  | High |
|:-----------|:-----:|:----:|
| **Stop**       | 1     | 2    |
| **Projectile**    | Smooth     | Waffle    |
| **Hook**       | 3      | 4   |

*Table 1 above represents the factors and their associated low and high settings on the statapult.*

\
\
########################################################################################
# Project Goal
The primary goal of this experiment is to identify the optimal Statapult configuration that acheives a target projectile launch of **20** inches with minimal error.

########################################################################################
# Design

Experimental Factors and Control Variable
- Design Type: 2^3 Full Factorial Design (3 factors at 2 levels each = 8 treatment combinations).
- Factor A - Stop Angle Pin Position:
  - Physical Effect: Controls the rotational stopping angle of the lever arm, determining the projectile release angle.
- Factor C - Projectile Type:
  - Physical Effect: Alters the surface drag during flight and the resulting velocity.
- Factor C - Hook Position:
  - Physical Effect: Alters where the rubber band attaches along the lever arm, changing applied torque and launch velocity.
- Control Variable - Tension Pin Position 4
  - Lowest tension level capable of consistently reaching the 20-inch target range.

Design Selection
- Sample size and Replication (N = 32)
  - Each of the 8 treatement combinations is replicated 4 times for a total of 32 shots.
- Randomization: All 32 trials are conducted in a randomized order to control for any inconsistencies between shots.
- Full factorial over Fractional Factorial
  - Full factorial reduces aliasing to prevent confounding of main effects with two factor interactions
  -  Full factorial ensures full data replication and completeness accounting for all variables within our 32 shot limit.
  -  Material cost is negligible, and 32 randomized runs fit within the available lab testing window.

\
\
#####################################################################################
# Data Inspection :dark_sunglasses:
In this section, I want to present the boxplot visualization that I have in my output folder which is a result of the R script.
\
![Boxplots of treatments](output/Screenshot%202026-12-06%20164707.png)
*Figure 1 depicts the shot distances by treatment combination. The average of each combination is represented by the line in the center of the box. There are no outliers in the combinations. 

\
\
#####################################################################################
# ANOVA 
The purpose of ANOVA is to test whether the differences observed between group averages are real effects caused by experimental settings or random trial noise.
- Signal: How much the average distance changes when adjusting factors from high to low. 
- Noise: How much the 4 replicate shots scatter within the same Statapult configuration. 

#####################################################################################
# ANOVA Analysis

![Full 3 Factor ANOVA](output/Screenshot%202026-12-06%20221801.png)

None of the two-way or three-way interactions are statistically significant (all p > 0.23), indicating that the effects of hook position, stop angle, and projectile surface act independently without amplifying or offsetting one another. 
#####################################################################################
# Regression
The purpose of Regression is to determine which Statapult factors are statistically signficant for affecting the launch distance. Regresion also measures overall predictive fit with adjusted R squared, explaining the percentage of the total variation in launch distance by the chosen Statapult variables versus unexplianed test noise. 
#####################################################################################
# Regression Analysis
![Q-Q Plot](output/Screenshot%202026-12-06%20164245.png)
![Residuals vs Fitted Plot](output/Screenshot%202026-12-06%20163609.png)

- Residuals stay roughly centered around zero across all fitted values holding linearity.
- Residuals vs. Fitted plot fans outward as launch distance increases showing non constant variance.
- The residuals are not completely normal with extreme outliers at higher launch distances. Although point predictions remain valid, p-values and confidence intervals should be interpreted with caution.
#####################################################################################
# Assumptions Check
Four core assumptions include linearity, independence, normality, and equal variance.
Linearity
- Requirement: The relationship between factor levels and launch distance must be linear
- Verification: Checked with residuals vs fitted values plot.
Independence of observations
- Requirement: Individual launch distances should not influence one another across trials
- Verification: Randomization of trial order
Normality of Residuals
- Requirement: Shot to shot error within each configuration should follow an approximately normal distritbution
- Verification: Checked visually using Q-Q plot and checked visually with shapiro-wilk test
Constant Variance
- Requirement: Shot to shot dispersion remains roughtly equal across all 8 statapult factor combinations
- Verification: Checked in a residuals vs fitted values plot.
  
However, as the regression analysis shows, the assumption of constant variance is proven not to hold in this scenario. The remainder of the assumptions 
#####################################################################################
# Testing Results and Final Verification Test
The results of our initial testing proved somewhat successful, allowing us to narrow down a range in which our target distance lie. Our main factors of stop pin position proved valuable to dial in the aproximate range with the tension pin held constant, but our factors of projectile type and stop pin position which were intended to dial in the exact distance proved unable to lead to exact positional hits on target. This was shown during our final verification test. Our verification shots were at Hook Position 4, Stop pin position 1, with a smooth projectile, which was the closest to our 20 inch distance target with an average of 17.5 inches across all identical shots. However, due to mislabling of the hook position, our shots had fallen short about 5 inches each time. We retried these verification shots at the correct statapult hook position, resulting in shot distances aligning with our original data values. Ultimately the closest we were able to get to our 20 inch distance target was about 2 inches short at approximately 18 inches. It was this combination of Statapult variables that best enabled reaching the target distance. 
  
#####################################################################################
# Conclusion and Recommendation
Our conclusion to reach an reliable statapult launch distance closest to 20 inches based on the factors of Hook position, Stop Angle Pin position, and Projectile type, holding tension pin variable at fixed position 4, is as follows: Hook position 4, Stop Angle Pin position 1, Smooth Projectile leading to an expected distance of 18 inches.
