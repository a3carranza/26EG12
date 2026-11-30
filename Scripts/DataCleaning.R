source("Library.R")


# Combined CSV ------------------------------------------------------------

# Run once to combine the raw participant files:
# Raw_data <- list.files("/Users/alejandrocarranza/Desktop/Experiment_data/Dissertation Work/26EG12/Raw Data/26EG12_CSV",
#                        pattern = ".csv", full.names = TRUE) %>%
#   lapply(read_csv) %>%
#   bind_rows()
#
# write_csv(Raw_data, "Data/Raw_Full_Data.csv")

Raw_data <- read_csv("Data/Raw_Full_Data.csv")


# Exclusions --------------------------------------------------------------

Math_Answers <- read_csv("Data/Math_Data_Graded.csv")

# Check: participants without exactly 4 graded math blocks
Math_Check <- Math_Answers %>%
  distinct(ID, block_number)
Math_Check %>% count(ID) %>% filter(n != 4)

# Participants without exactly 4 dual-task typing blocks
Typing_Check <- Raw_data %>%
  select(ID, block_number, Experiment_Section, sequence_count) %>%
  filter(Experiment_Section %in% "Math_DualTask") %>%
  distinct() %>%
  count(ID) %>%
  filter(n != 4)

# Participants flagged for exclusion during grading
Exclude_math <- Math_Answers %>%
  filter(Participant_Answer == "EXCLUDE_PARTICIPANT") %>%
  distinct(ID)

Total_Exclude <- full_join(Exclude_math, Typing_Check, by = "ID") %>%
  distinct(ID)
 count(Total_Exclude)

# Math Data Graded --------------------------------------------------------

Math_Answers_Clean <- Math_Answers %>%
  filter(!ID %in% Total_Exclude$ID)

write_csv(Math_Answers_Clean, "Data/Math_Data_Graded_Clean.csv")


# Demographics ------------------------------------------------------------

Demo <- Raw_data %>%
  select(ID, gender, age, feedback) %>%
  distinct() %>%
  filter(!ID %in% Total_Exclude$ID)

write_csv(Demo, "Data/Demographics.csv")

mean_demo <- Demo %>%
  summarise(Mean = mean(age), n = n())

Gender_demo <- Demo %>% count(gender)


# Baseline & Post Score ---------------------------------------------------

Continous_typing <- Raw_data %>%
  select(ID, Experiment_Section, sequence_count) %>%
  filter(Experiment_Section %in% c("Continuous_Typing_base", "Continuous_Typing_post")) %>%
  distinct() %>%
  filter(!ID %in% Total_Exclude$ID)

write_csv(Continous_typing, "Data/Continuous_Typing_Data.csv")


# Math Typing Scores ------------------------------------------------------

Math_typing <- Raw_data %>%
  select(ID, condition, block_number, focus_direction, math_difficulty,
         Experiment_Section, sequence_count) %>%
  filter(Experiment_Section %in% "Math_DualTask") %>%
  distinct() %>%
  filter(!ID %in% Total_Exclude$ID)

write_csv(Math_typing, "Data/Math_Typing_Data.csv")


# Math Type RT ------------------------------------------------------------

Math_typing_rt <- Raw_data %>%
  select(ID, condition, block_number, focus_direction, math_difficulty,
         Experiment_Section, sequence_rt, sequence_number) %>%
  filter(Experiment_Section %in% "Math_DualTask") %>%
  filter(!ID %in% Total_Exclude$ID)

write_csv(Math_typing_rt, "Data/Math_Typing_Data_RT.csv")


# Cognitive Load ----------------------------------------------------------

Cog_load <- Raw_data %>%
  select(ID, condition, block_number, focus_direction, math_difficulty,
         Experiment_Section, cognitive_load) %>%
  filter(Experiment_Section %in% "cognitive_load_Rating") %>%
  distinct() %>%
  filter(!ID %in% Total_Exclude$ID)

write_csv(Cog_load, "Data/Cog_Load.csv")


# Math Problems (run once to make grading sheets) -------------------------

# Math_Problems <- Raw_data %>%
#   select(
#     ID, condition, focus_direction, math_difficulty,
#     Experiment_Section, block_number, math_problem_order,
#     math_problem_text, math_problem_answer
#   ) %>%
#   filter(Experiment_Section == "Math_Problems_Displayed") %>%
#   distinct() %>%
#   mutate(
#     Participant_Answer = "",
#     Number_Attempted = ""
#   ) %>%
#   filter(!ID %in% Typing_Check$ID) %>%
#   ungroup() %>%
#   mutate(
#     grader = (match(ID, unique(ID)) - 1) %% 4 + 1
#   )
# Math_Problems$grader <- as_factor(Math_Problems$grader)
# Math_Problems$grader <- recode_factor(
#   Math_Problems$grader,
#   "1" = "He",
#   "2" = "Mi",
#   "3" = "Au",
#   "4" = "Pr"
# )
#
# Math_Problems %>%
#   distinct(ID, grader) %>%
#   count(grader)
#
# write_csv(Math_Problems, "Data/Math_Problems_data.csv")
