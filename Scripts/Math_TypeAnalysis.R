source("Library.R")

library(rstatix)
# Load data ---------------------------------------------------------------

Math_Data <- read_csv("Data/Math_Typing_Data.csv") %>%
  mutate(across(c(ID, focus_direction, math_difficulty), as.factor))

RT_data <- read_csv("Data/Math_Typing_Data_RT.csv") %>%
  mutate(across(c(ID, focus_direction, math_difficulty), as.factor))

Continous_Data <- read_csv("Data/Continuous_Typing_Data.csv") %>%
  mutate(
    condition = case_when(
      Experiment_Section == "Continuous_Typing_base" ~ "Baseline",
      Experiment_Section == "Continuous_Typing_post" ~ "Post"
    ),
    ID = as.factor(ID)
  )

# Wide_Math <- Math_Data %>%
#   pivot_wider(
#     id_cols     = ID,
#     names_from  = condition,
#     values_from = sequence_count
#   )
#
# write_csv(Wide_Math, "Data/Wide_Sequence.csv")


# Math Data ---------------------------------------------------------------

count <- Math_Data %>% distinct(ID)

model <- aov(
  sequence_count ~ focus_direction * math_difficulty +
    Error(ID / (focus_direction * math_difficulty)),
  data = Math_Data
)
summary(model)
effectsize::eta_squared(model, partial = TRUE)

focus_avg <- Math_Data %>%
  group_by(focus_direction) %>%
  summarise(Mean = mean(sequence_count), SD = sd(sequence_count))

Cog_avg <- Math_Data %>%
  group_by(math_difficulty) %>%
  summarise(Mean = mean(sequence_count), SD = sd(sequence_count))

Int_abg <- Math_Data %>%
  group_by(math_difficulty, focus_direction) %>%
  summarise(Mean = mean(sequence_count),
            SD   = sd(sequence_count),
            SE   = SD / sqrt(n()),
            .groups = "drop")


# RT data -----------------------------------------------------------------

MixedModel <- lmer(
  sequence_rt ~ math_difficulty * focus_direction + (1 | ID),
  data = RT_data
)
anova(MixedModel)

RT_data$seq_c <- scale(RT_data$sequence_number)

contrasts(RT_data$math_difficulty) <- contr.sum
contrasts(RT_data$focus_direction) <- contr.sum

MixedModel2 <- glmer(
  sequence_rt ~ math_difficulty * focus_direction + seq_c + (1 + seq_c | ID),
  data = RT_data,
  family = Gamma(link = "log")
)

Anova(MixedModel2, type = "III")

emmeans(MixedModel2, ~ focus_direction, type = "response")


# Graphs ------------------------------------------------------------------

Graph_data <- Math_Data
Graph_data$math_difficulty <- fct_recode(Graph_data$math_difficulty,
                                         "Low"  = "easy",
                                         "High" = "hard")
Graph_data$focus_direction <- fct_recode(Graph_data$focus_direction,
                                         "Math Focus"        = "math",
                                         "Typing Task Focus" = "typing")

Math_graph <- ggplot(Graph_data, aes(x = math_difficulty,
                                     y = sequence_count,
                                     fill = focus_direction)) +
  geom_bar(stat = "summary", fun = "mean", position = position_dodge(1)) +
  geom_errorbar(stat = "summary",
                fun.data = mean_se,
                position = position_dodge(1),
                width = 0.2,
                color = "black") +
  scale_y_continuous(
    breaks = seq(0, 50, 10),
    expand = c(0, 0)
  ) +
  scale_fill_manual(values = c(
    "Math Focus"        = "#dc267f",
    "Typing Task Focus" = "#785ef0"
  )) +
  coord_cartesian(ylim = c(0, 50)) +
  labs(x = "Cognitive Load", y = "Average Sequence Completed", fill = "Task Instructions") +
  theme_classic() +
  theme(
    text = element_text(size = 16, color = "black", family = "Arial"),
    plot.background = element_rect(fill = "white", color = NA),
    panel.background = element_rect(fill = "white", color = NA),
    axis.line = element_line(color = "black"),
    axis.ticks = element_line(color = "black"),
    axis.text = element_text(color = "black"),
    axis.title = element_text(color = "black"),
    legend.background = element_rect(fill = "white", color = NA),
    legend.key = element_rect(fill = "white", color = NA),
    legend.text = element_text(color = "black"),
    legend.title = element_text(color = "black")
  )

Math_graph

ModelMeans <- emmeans(
  MixedModel2,
  ~ math_difficulty * focus_direction,
  type = "response"
) %>%
  as.data.frame()

RT_Graph <- ggplot(ModelMeans,
                   aes(x = math_difficulty,
                       y = response,
                       color = focus_direction,
                       group = focus_direction)) +
  geom_point(size = 3,
             position = position_dodge(width = 0.1)) +
  geom_line(linewidth = 1,
            position = position_dodge(width = 0.1)) +
  geom_errorbar(aes(ymin = asymp.LCL, ymax = asymp.UCL),
                width = 0.1,
                position = position_dodge(width = 0.1)) +
  coord_cartesian(ylim = c(0, 800)) +
  scale_y_continuous(
    breaks = seq(0, 800, by = 100)
  ) +
  labs(
    x = "Math Difficulty",
    y = "Estimated Mean Reaction Time (ms)",
    color = "Focus Direction",
    title = "Effect of Math Difficulty and Focus Direction on Reaction Time"
  ) +
  theme_classic(base_size = 13)

RT_Graph


# Baseline/Post stats -----------------------------------------------------

continous_average <- Continous_Data %>%
  group_by(condition) %>%
  summarise(Mean = mean(sequence_count, na.rm = TRUE))


# Math + Baseline/Post ----------------------------------------------------

combined_math <- bind_rows(Math_Data, Continous_Data) %>%
  mutate(
    block_number = case_when(
      condition == "Baseline" ~ 0,
      condition == "Post"     ~ 5,
      TRUE                    ~ as.numeric(block_number)
    ),
    block_number = factor(block_number),
    ID = as.factor(ID)
  )%>%mutate(block_number = fct_recode(block_number,
                                       "Baseline"    = "0",
                                       "Block 1" = "1",
                                       "Block 2" = "2",
                                       "Block 3" = "3",
                                       "Block 4" = "4",
                                       "Post"      = "5"),
             block_number = fct_relevel(block_number,
                                        "Baseline", "Block 1", "Block 2", "Block 3", 
                                        "Block 4", "Post"))




time.aov <- anova_test(data = combined_math, dv = sequence_count, wid = ID,
                       within = block_number)
get_anova_table(time.aov)

time_pair <- time_pair <- combined_math %>%
  pairwise_t_test(sequence_count ~ block_number, paired = TRUE,
                  p.adjust.method = "holm")
time_pair

time_point <- ggplot(combined_math, aes(x = block_number,
                                        y = sequence_count,
                                        group = 1)) +
  stat_summary(fun = mean, geom = "line", color = "black", linewidth = 1) +
  stat_summary(fun = mean, geom = "point", color = "black", size = 3) +
  stat_summary(fun.data = mean_se, geom = "errorbar",
               width = 0.2, color = "black", linewidth = 0.8) +
  scale_x_discrete(labels = c("0" = "Baseline", "5" = "Post")) +
  scale_y_continuous(breaks = seq(0, 70, by = 10)) +
  coord_cartesian(ylim = c(0, 70)) +
  labs(x = "Time Point", y = "Sequence Count") +
  theme_classic(base_size = 16) +
  theme(
    text = element_text(color = "black"),
    plot.background = element_rect(fill = "white", color = NA),
    panel.background = element_rect(fill = "white", color = NA),
    axis.line = element_line(color = "black"),
    axis.ticks = element_line(color = "black"),
    axis.text = element_text(color = "black"),
    axis.title = element_text(color = "black"),
    legend.background = element_rect(fill = "white", color = NA),
    legend.key = element_rect(fill = "white", color = NA),
    legend.text = element_text(color = "black"),
    legend.title = element_text(color = "black")
  )

time_point

# Check: participants missing from either data set
# (needs Number_completed, which is created in Math_Answers.R -- run that first)
all_data <- merge(Number_completed, Math_Data, by = "ID") %>%
  count(ID) %>%
  filter(n != 16)


# Power simulation (not run) ----------------------------------------------

# type_model <- lmer(
#   sequence_count ~ focus_direction * math_difficulty + (1 | ID),
#   data = Math_Data
# )
#
# summary(type_model)
# fixef(type_model)
#
# # Set the interaction effect to your smallest effect of interest
# sesoi2 <- 0.20
# fixef(type_model)["focus_directiontyping:math_difficultyhard"] <- sesoi2
#
# # Extend the number of participants
# type_model_extended <- extend(
#   type_model,
#   along = "ID",
#   n = 100
# )
#
# # Run the power curve
# power_results <- powerCurve(
#   type_model_extended,
#   along = "ID",
#   breaks = seq(40, 100, by = 2),
#   test = fixed("focus_directiontyping:math_difficultyhard", "t"),
#   nsim = 1000,
#   progress = TRUE
# )
#
# power_results
# plot(power_results)