library(tidyverse)
library(dplyr)
library(ggplot2)
library(tableone)

# Read the dataset locally; do not commit participant-level data.
data_path <- Sys.getenv("CAMCAN_DATA_PATH", unset = file.path("data", "camcan_data.csv"))
if (!file.exists(data_path)) {
  stop("Dataset not found. Put an authorised copy at data/camcan_data.csv or set CAMCAN_DATA_PATH.")
}
df <- read.csv(data_path, stringsAsFactors = T)
str(df)
summary(df)

df <- df %>%
  rename(
    Left_Hippocampus = SubcGM_Left_Hippocampus,
    Right_Hippocampus = SubcGM_Right_Hippocampus,
    TIV = BrainSegVoltoeTIV
  )

df_reduced <- df %>%
  filter(education != "", age >= 50, memory != 0)

df_reduced <- df_reduced[complete.cases(df_reduced[, c("memory", "age", "education", "income","TIV", "Left_Hippocampus","Right_Hippocampus")]), ]
df_reduced$income <- as.factor(df_reduced$income)
df_reduced <- df_reduced[,c("sex","memory", "age", "education", "income","TIV","Left_Hippocampus", "Right_Hippocampus")]
df_reduced$hippocampus <- df_reduced$Left_Hippocampus + df_reduced$Right_Hippocampus

#summary of demographic variables

vars <- c("age", "memory", "sex", "education", "income")

CreateTableOne(vars = vars, data = df_reduced)

summary(df_reduced$age)

#testing relationship between memory and education, income and age
model_mem_full <- glm(cbind(memory, 26 - memory) ~ scale(age)*education+scale(age)*income+scale(TIV)+ sex,
                     family = binomial,
                     data = df_reduced)
summary(model_mem_full)


model_mem_edu <- glm(cbind(memory, 26 - memory) ~ scale(age)*education+scale(TIV) + sex,
                      family = binomial,
                      data = df_reduced)
summary(model_mem_edu)

plot(model_mem_full)

anova(model_mem_edu,model_mem_full,test = "Chisq")
coef(model_mem_edu)
coef(model_mem_full)

exp(coef(model_mem_full))
exp(confint(model_mem_full))

#testing associations between education and income level
df_reduced$education <- droplevels(df_reduced$education)
contingency_table <- table(df_reduced$education, df_reduced$income)
chisq.test(contingency_table)

prop.table(table(df_reduced$education, df_reduced$income), 1)

ggplot(df_reduced, aes(x = income, fill = education)) +
  geom_bar(position = "fill") +
  labs(y = "Proportion",x="Income",fill = "Education")+
  theme_classic() +
  theme(
    axis.title.x = element_text(margin = margin(t = 15)), 
    axis.title.y = element_text(margin = margin(r = 15)),
    axis.title = element_text(size = 20),
    axis.text  = element_text(size = 19),
    legend.title = element_text(size = 20),
    legend.text  = element_text(size = 19))+
  scale_fill_manual(values = c(
    "Degree" = "mediumpurple",
    "Other" = "tan1"
  )
  )

#testing for multi-collinearity
library(car)
vif(model_mem_full,type = 'predictor')


#plotting memory against age, grouped by education

ggplot(df_reduced, aes(x = age, y = memory / 26, colour = education,fill = education)) +
  geom_smooth(method = "glm",
              method.args = list(family = binomial),
              formula = y ~ x,
              se = TRUE,
              alpha = 0.2) +
  coord_cartesian(ylim = c(0, 1)) +
  labs(x = "Age", y = "Memory (proportion correct)", colour = "Education") +
  theme_classic()+
  theme(
    axis.title.x = element_text(margin = margin(t = 15)), 
    axis.title.y = element_text(margin = margin(r = 15)),
    axis.title = element_text(size = 20),
    axis.text  = element_text(size = 19),
    legend.title = element_text(size = 20),
    legend.text  = element_text(size = 19)
  ) +
  scale_colour_manual(values = c(
    "Degree" = "mediumpurple",
    "Other" = "darkorange"
  )) +
  scale_fill_manual(values = c(
    "Degree" = "mediumpurple",
    "Other" = "darkorange"
  )) +
  guides(fill = "none")

ggplot(df_reduced, aes(x = age, y = memory / 26, colour = education,fill = education)) +
  geom_smooth(method = "glm",
              method.args = list(family = binomial),
              formula = y ~ x,
              se = TRUE,
              alpha = 0.2) +
  labs(x = "Age", y = "Memory (proportion correct)", colour = "Education") +
  theme_classic()+
  theme(
    axis.title.x = element_text(margin = margin(t = 15)), 
    axis.title.y = element_text(margin = margin(r = 15)),
    axis.title = element_text(size = 20),
    axis.text  = element_text(size = 19),
    legend.title = element_text(size = 20),
    legend.text  = element_text(size = 19)
  ) +
  scale_colour_manual(values = c(
    "Degree" = "mediumpurple",
    "Other" = "darkorange"
  )) +
    scale_fill_manual(values = c(
      "Degree" = "mediumpurple",
      "Other" = "darkorange"
    )) +
  guides(fill = "none")

#plotting memory against age, grouped by income
ggplot(df_reduced, aes(x = age, y = memory / 26, colour = income,fill = income)) +
  geom_smooth(method = "glm",
              method.args = list(family = binomial),
              formula = y ~ x,
              se = TRUE,
              alpha = 0.15) +
  coord_cartesian(ylim = c(0, 1)) +
  labs(x = "Age", y = "Memory (proportion correct)", colour = "Income") +
  theme_classic() +
  theme(
    axis.title.x = element_text(margin = margin(t = 15)), 
    axis.title.y = element_text(margin = margin(r = 15)),
    axis.title = element_text(size = 20),
    axis.text  = element_text(size = 19),
    legend.title = element_text(size = 20),
    legend.text  = element_text(size = 19)
  )+
  guides(fill = "none")

