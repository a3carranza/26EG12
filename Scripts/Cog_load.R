source("Library.R")

Cog_load<- read_csv("Data/Cog_load.csv")%>%  
  mutate(ID=as.factor(ID), 
         focus_direction= as.factor(focus_direction),
         math_difficulty = as.factor(math_difficulty),
         condition = as.factor(condition))



# Analysis ----------------------------------------------------------------

cog_model<- aov(cognitive_load ~ focus_direction * math_difficulty + Error(ID/(focus_direction * math_difficulty)), 
                data = Cog_load)
summary(cog_model)


# Graph -------------------------------------------------------------------


Cog_graph<-Cog_load
Cog_graph$math_difficulty<- fct_recode(Cog_graph$math_difficulty,
                                        "Low"= "easy",
                                        "High"= "hard")
Cog_graph$focus_direction<- fct_recode(Cog_graph$focus_direction,
                                        "Math Focus"= "math",
                                        "Typing Task Focus"= "typing")

Load_graph<-ggplot(Cog_graph, aes(x=math_difficulty, y =cognitive_load, fill = focus_direction)) +
  geom_bar(stat="summary", fun = "mean", position= position_dodge(1)) +
  geom_errorbar(  stat = "summary",
                  fun.data = mean_se,
                  position = position_dodge(1),
                  width = 0.2,
                  color="black")+
  scale_y_continuous(
    breaks = seq(0, 9, 1),
    expand = c(0, 0)
  ) +
  scale_fill_manual(values = c(
    "Math Focus" = "#dc267f",
    "Typing Task Focus" = "#785ef0"
  ))+
  coord_cartesian(ylim = c(0, 9)) +
  labs(x = "Cognitive Load", y = "Cognitive Load Rating", fill = "Task Instructions") +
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
Load_graph

