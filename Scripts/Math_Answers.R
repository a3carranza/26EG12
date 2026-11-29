source("Library.R")


# Math Data ---------------------------------------------------------------


Math_answers<- read_csv("Data/Math_Data_Graded_Clean.csv") %>%
  group_by(ID, block_number) %>%
  mutate(Block_Score = sum(Participant_Answer, na.rm = TRUE)) %>%
  ungroup()

Number_completed<- Math_answers%>%select(ID, focus_direction,math_difficulty, block_number, 
                                         Number_Attempted, Block_Score, condition)%>% distinct()%>%
  mutate(Proportion_correct= Block_Score/Number_Attempted)%>%
  distinct()%>%mutate(Block_Percent = Block_Score/20)%>%
  mutate(ID= as.factor(ID), 
         focus_direction=as.factor(focus_direction), 
         math_difficulty=as.factor(math_difficulty),
         condition = as.factor(condition))
# that id is in one data set but not the other?

Number_completed%>%count(ID)%>% filter(n!=4)

Wide_Math_Score <- Number_completed %>%
  pivot_wider(
    id_cols     = ID,                
    names_from  = condition,
    values_from = Block_Score
  )

write_csv(Wide_Math_Score, "Data/Math_Scores_wide.csv")

# Analysis based on Proportion completed from Attempted --------------------------------------


model_num<-aov(Proportion_correct ~ focus_direction * math_difficulty + Error(ID/(focus_direction * math_difficulty)), 
           data = Number_completed)
summary(model_num)


Number_graph<-ggplot(Number_completed, aes(x=math_difficulty, y =Proportion_correct, fill = focus_direction)) +
  geom_bar(stat="summary", fun = "mean", position= position_dodge(1)) +
  geom_errorbar(  stat = "summary",
                  fun.data = mean_se,
                  position = position_dodge(1),
                  width = 0.2)+
  scale_y_continuous(
    breaks = seq(0, 20, .20),
    expand = c(0, 0)
  ) +
  scale_fill_manual(values = c(
    "math" = "#dc267f",
    "typing" = "#785ef0"
  ))+
  coord_cartesian(ylim = c(0, 1)) +
  labs(x = "Cognitive Load", y = "Average Block Score", fill = "Task Instructions") +
  theme_classic() +
  theme(text = element_text(size = 16))+
  theme_classic()


Number_graph



# Analysis based on Raw score per block ---------------------------------------

#Anova
model_score<-aov(Block_Percent ~ focus_direction * math_difficulty + Error(ID/(focus_direction * math_difficulty)), 
               data = Number_completed)
summary(model_score)
eta_squared(model_score, partial = TRUE)

# Means
mathdiff_means<- Number_completed%>%group_by(math_difficulty)%>%
  summarise(Means = mean(Block_Score), SD = sd(Block_Score))
Typedir_Means<- Number_completed%>%group_by(focus_direction)%>%
  summarise(Means = mean(Block_Score), SD = sd(Block_Score))
Int_means<- Number_completed%>%group_by(math_difficulty,focus_direction)%>%
  summarise(Means = mean(Block_Score), SD = sd(Block_Score),SE= (SD/sqrt(count(Number_completed)/4)))


# Graphs

Graph_data<-Number_completed
Graph_data$math_difficulty<- fct_recode(Graph_data$math_difficulty,
                                        "Low"= "easy",
                                        "High"= "hard")
Graph_data$focus_direction<- fct_recode(Graph_data$focus_direction,
                                        "Math Focus"= "math",
                                        "Typing Task Focus"= "typing")

score_graph<-ggplot(Graph_data, aes(x=math_difficulty, y =Block_Score, fill = focus_direction)) +
  geom_bar(stat="summary", fun = "mean", position= position_dodge(1)) +
  geom_errorbar(  stat = "summary",
                  fun.data = mean_se,
                  position = position_dodge(1),
                  width = 0.2,
                  color="black")+
  scale_y_continuous(
    breaks = seq(0, 20, 5),
    expand = c(0, 0)
  ) +
  scale_fill_manual(values = c(
    "Math Focus" = "#dc267f",
    "Typing Task Focus" = "#785ef0"
  ))+
  coord_cartesian(ylim = c(0, 20)) +
  labs(x = "Cognitive Load", y = "Mean Math Score", fill = "Task Instructions") +
  theme_classic() +
  theme(text = element_text(size = 16))+
  theme_classic()+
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
score_graph

# Number attempted analysis IGNORE TBH  ----------------------------------------------
# 
# model_attempts <- aov(
#   Number_Attempted ~ focus_direction * math_difficulty +
#     Error(ID/(focus_direction * math_difficulty)),
#   data = Number_completed
# )
# 
# summary(model_attempts)
# 
# attempted_graph<-ggplot(Number_completed, aes(x=math_difficulty, y =Number_Attempted, fill = focus_direction)) +
#   geom_bar(stat="summary", fun = "mean", position= position_dodge(1)) +
#   geom_errorbar(  stat = "summary",
#                   fun.data = mean_se,
#                   position = position_dodge(1),
#                   width = 0.2)+
#   scale_y_continuous(
#     breaks = seq(0, 100, 20),
#     expand = c(0, 0)
#   ) +
#   coord_cartesian(ylim = c(0, 100)) +
#   labs(x = "Cognitive Load", y = "Average Block Score", fill = "Task Instructions") +
#   theme_classic() +
#   theme(text = element_text(size = 16))+
#   theme_classic()
# 
# attempted_graph

