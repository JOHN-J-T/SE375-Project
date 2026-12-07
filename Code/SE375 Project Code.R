library(readxl)

df_effects <- read_excel(file.choose())

# Clean column names
names(df_effects) <- trimws(names(df_effects))

# Format variables
df_effects$A <- as.numeric(df_effects$A)
df_effects$B <- as.numeric(df_effects$B)
df_effects$C <- as.numeric(df_effects$C)
df_effects$Distance <- as.numeric(df_effects$Distance)

df_effects$Run <- factor(
  trimws(as.character(df_effects$Run)),
  levels = c("a", "b", "c", "abc")
)

# Linear Regression
mod_lm <- lm(Distance ~ A + B + C,
             data = df_effects)

summary(mod_lm)


# Average Distance Bar Graph
avg <- tapply(df_effects$Distance,
              df_effects$Run, mean)

bp <- barplot(avg,
              main = "Average Distance by Treatment",
              xlab = "Treatment Combination",
              ylab = "Average Distance (inches)",
              col = "steelblue",
              ylim = c(0, 200))

abline(h = 95, col = "red", lty = 2, lwd = 2)

text(bp, avg + 5, labels = round(avg, 2))

legend("topleft",
       legend = "95-inch Target",
       col = "red", lty = 2, bty = "n")


# Boxplot
boxplot(Distance ~ Run,
        data = df_effects,
        main = "Distance Variability by Treatment",
        xlab = "Treatment Combination",
        ylab = "Distance (inches)",
        col = "lightblue",
        ylim = c(60, 180))

abline(h = 90, col = "red", lty = 2, lwd = 2)

stripchart(Distance ~ Run,
           data = df_effects,
           vertical = TRUE,
           method = "jitter",
           add = TRUE,
           pch = 19)


# ANOVA
anova_model <- aov(Distance ~ A + B + C,
                   data = df_effects)

summary(anova_model)


# Percentage Contribution of Each Factor
results <- as.data.frame(anova(anova_model))

results$Contribution <-
  100 * results$"Sum Sq" / sum(results$"Sum Sq")

print(results)


# Factorial Effects
effects <- 2 * coef(mod_lm)[-1]

print(effects)


# Percentage Contribution Graph
barplot(results$Contribution[1:3],
        names.arg = c("Hook", "Stop", "Tension"),
        main = "Percentage Contribution by Factor",
        ylab = "Percentage of Total Variation",
        col = "steelblue",
        ylim = c(0, 100))

