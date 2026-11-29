source("Library.r")


# Combined CSV ------------------------------------------------------------

#  Raw_data<-list.files("/Users/alejandrocarranza/Desktop/Experiment_data/Dissertation Work/26EG12/Raw Data/26EG12_CSV",
#                      pattern = ".csv", full.names = TRUE)%>%
#  lapply(read_csv)%>% bind_rows()
# 
# write_csv(Raw_data, "Data/Raw_Full_Data.csv")



Raw_data<- read_csv("Data/Raw_Full_Data.csv")

# Filter_out<-Raw_data%>%group_by(ID)%>%select("ID", "condition","block_number", "focus_direction", "math_difficulty", "Experiment_Section", "sequence_count")%>% 
#   filter(Experiment_Section%in% "Math_DualTask")%>%
#   distinct(.keep_all = TRUE)%>%count(ID)%>% filter(n!=4)%>%select(ID)
# 
Math_Answers<-read_csv("Data/Math_Data_Graded.csv")

Math_Check<-read_csv("Data/Math_Data_Graded.csv")%>%
group_by(ID, block_number)%>%ungroup()%>%select(ID, block_number)%>% distinct()
 Math_Check%>%count(ID)%>% filter(n!=4)

Typing_Check<-Raw_data%>%group_by(ID)%>%select("ID", "block_number","Experiment_Section", "sequence_count")%>% 
  filter(Experiment_Section%in% "Math_DualTask")%>%
  distinct(.keep_all = TRUE)%>%count(ID)%>% filter(n!=4)


Exclude_math<-Math_Answers%>%
  filter(Participant_Answer=="EXCLUDE_PARTICIPANT")%>%
  distinct(ID)

 Total_Exclude <- full_join(Exclude_math, Typing_Check, by = "ID") %>%
   distinct(ID)


# Math Data Graded------------------------------------------------------------
Math_Answers<-read_csv("Data/Math_Data_Graded.csv")

Math_Answers_Clean<-Math_Answers %>%
  filter(!ID %in% Total_Exclude$ID)

write_csv(Math_Answers_Clean, "Data/Math_Data_Graded_Clean.csv")


# Demographics ------------------------------------------------------------------

Demo<- Raw_data%>%group_by(ID)%>%select("ID", "gender", "age", "feedback")%>%
  distinct(.keep_all = TRUE)%>%
  filter(!ID %in% Total_Exclude$ID)%>%
  ungroup()
#Select people to remove for example
write_csv(Demo, "Data/Demographics.csv")

mean_demo<-Demo%>%
  summarise(Mean = mean(age), n=n())

Gender_demo<-Demo%>%count(gender)


# Baseline & Post Score ---------------------------------------------------

Continous_typing<- Raw_data%>%group_by(ID)%>%select("ID", "Experiment_Section", "sequence_count")%>% 
  filter(Experiment_Section%in%c("Continuous_Typing_base", "Continuous_Typing_post"))%>%
  distinct(.keep_all = TRUE)%>% 
  filter(!ID %in% Total_Exclude$ID)
write_csv(Continous_typing, "Data/Continuous_Typing_Data.csv")

# Math Typing Scores ------------------------------------------------------

Math_typing<-Raw_data%>%group_by(ID)%>%select("ID", "condition","block_number", "focus_direction", "math_difficulty", "Experiment_Section", "sequence_count")%>% 
  filter(Experiment_Section%in% "Math_DualTask")%>%
  distinct(.keep_all = TRUE)%>%  
  filter(!ID %in% Total_Exclude$ID)


write_csv(Math_typing, "Data/Math_Typing_Data.csv")



# Math Type RT ------------------------------------------------------------

Math_typing_rt<-Raw_data%>%group_by(ID)%>%select("ID", "condition","block_number", "focus_direction", "math_difficulty", "Experiment_Section", "sequence_rt", "sequence_number")%>% 
  filter(Experiment_Section%in% "Math_DualTask")%>% 
  filter(!ID %in% Total_Exclude$ID)

write_csv(Math_typing_rt, "Data/Math_Typing_Data_RT.csv")

# Cognitive Load ----------------------------------------------------------

Cog_load<- Raw_data%>%group_by(ID)%>%select("ID", "condition","block_number", "focus_direction", "math_difficulty", "Experiment_Section", "cognitive_load")%>% 
  filter(Experiment_Section%in% "cognitive_load_Rating")%>%
  distinct(.keep_all = TRUE)%>%  
  filter(!ID %in% Total_Exclude$ID)%>%
  mutate(ID=as.factor(ID), focus_direction= as.factor(focus_direction), 
         math_difficulty = as.factor(math_difficulty))

write_csv(Cog_load, "Data/Cog_Load.csv")

# Math Problems -----------------------------------------------------------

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
# Math_Problems$grader<-as_factor(Math_Problems$grader)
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
# 
# 
