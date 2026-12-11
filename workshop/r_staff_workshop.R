# ==============================================================================
# Getting started with R and RStudio: workshop script
# ==============================================================================
#
# How to work with this script
# - Save this script and pupils.csv in the same folder.
# - Set that folder as working directory:
#   Session > Set Working Directory > Choose Directory
# - Run a line: put the cursor in the line and press Ctrl + Enter (Mac: Cmd + Enter).
#   Output appears in the Console (bottom left), plots in the Plots pane (bottom right).
# - Read the comments above each line before you run it.
# - Lines starting with # are comments: R does not run them.
# - Help on any function: type ?[name_of_function] and run.
#
# The data: 120 primary school pupils (60 per group) in an evaluation of a
# classroom programme for social-emotional learning.
#   group      control or intervention
#   age        age in years (8 to 12)
#   behaviour  teacher-rated behaviour problems (higher = more problems)
#   wellbeing  self-reported wellbeing (higher = better); some missing
#
# Before you start: getwd() prints the working directory.
# It should be the folder that holds this script and pupils.csv.
getwd()


# --- Step 1: Load the data ----------------------------------------------------

# read.csv() reads a comma-separated file into a data frame.
# <- stores the result in an object called pupils (see the Environment pane).
# stringsAsFactors = TRUE turns text columns into factors (categorical).
pupils <- read.csv("pupils.csv", stringsAsFactors = TRUE)

# dim() gives the number of rows (pupils) and columns (variables).
# Check: should be 120 4
dim(pupils)


# --- Step 2: View the data ----------------------------------------------------

# View() opens the data as a spreadsheet in a new tab (read-only).
View(pupils)

# head() prints the first six rows in the Console.
head(pupils)

# str() shows the structure: the type and first values of each variable.
# Factor = categorical, int = whole number, NA = missing value.
str(pupils)


# --- Step 3: Plot the data ----------------------------------------------------

# $ selects one variable (column) from a data frame, e.g. pupils$age.
# hist() draws a histogram: the distribution of one numeric variable.
# Call ?hist to inspect how the arguments work.
hist(pupils$wellbeing, col = "steelblue", main = "Wellbeing", xlab = "wellbeing score")

# plot(y ~ x, data = ...) draws a scatterplot. Read ~ as "by".
# Call ?plot to inspect how the arguments work.
plot(wellbeing ~ behaviour, data = pupils, pch = 19, col = "steelblue", 
     main = "Wellbeing by behaviour problems")

# Question: how is wellbeing related to behaviour problems?


# --- Step 4: Descriptive statistics -------------------------------------------

# summary() gives minimum, quartiles, median, mean and maximum per variable,
# counts per category for factors, and the number of missing values (NA's).
summary(pupils)

# One missing value is enough for mean() to return NA.
mean(pupils$wellbeing)

# The argument na.rm = TRUE removes missing values before computing.
# Check: 26.22857
mean(pupils$wellbeing, na.rm = TRUE)

# the function sd() computes the standard deviation, again without missing values.
# Try it yourself and compute the standard deviation.
# Check: 5.394543



# --- Step 5: Group comparison plot --------------------------------------------

# tapply(x, groups, function, ...) applies a function to x within each group.
# Arguments after the function (here na.rm = TRUE) are passed on to it.
# Check: control 24.13, intervention 28.37
tapply(pupils$wellbeing, pupils$group, mean, na.rm = TRUE)

# boxplot(y ~ group) shows median, quartiles and range per group.
boxplot(wellbeing ~ group, data = pupils, col = c("steelblue", "darkorange"),
        main = "Wellbeing by group", ylab = "wellbeing score")


# --- Step 6: t-test -----------------------------------------------------------

# t.test(y ~ group) compares the means of two groups. By default R uses the
# Welch t-test, which does not assume equal variances in the groups.
# Pupils with a missing wellbeing score are left out (complete cases).
# In the output, read: t, df, p-value, the 95% confidence interval and the
# two group means. The interval is for control minus intervention, so
# negative values mean the intervention group scores higher.
t.test(wellbeing ~ group, data = pupils)

# Try yourself and run a t.test assuming equal variances.
# Call ?t.test to inspect the arguments first.
# Does your interpretation of the group difference change?



# --- Step 7: Inspect missing values -------------------------------------------

# is.na() returns TRUE for a missing value and FALSE otherwise.
is.na(pupils)

# R counts TRUE as 1 and FALSE as 0.
# colSums() adds up per column: the number of NAs per variable.
colSums(is.na(pupils))

# The mean of TRUE/FALSE values is the share of TRUE: the share missing.
# Check: 0.125
mean(is.na(pupils$wellbeing))

# table() counts combinations: missing (TRUE) or not (FALSE) per group.
table(pupils$group, is.na(pupils$wellbeing))


# --- Step 8: Plot missingness on covariates -----------------------------------

# Do pupils with a missing wellbeing score differ on the other variables?
# If so, the data are not missing completely at random (MCAR), and
# complete-case results such as the t-test in Step 6 can be biased.
boxplot(behaviour ~ is.na(wellbeing), data = pupils, col = "steelblue",
        names = c("observed", "missing"), xlab = "wellbeing score",
        main = "Behaviour problems")

# The same plot for age.
boxplot(age ~ is.na(wellbeing), data = pupils, col = "steelblue",
        names = c("observed", "missing"), xlab = "wellbeing score",
        main = "Age")

# Question: which variable is related to missing wellbeing scores?



# Well done! Save your script: Ctrl + S (Mac: Cmd + S).
