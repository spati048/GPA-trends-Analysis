library(ggplot2)
library(dplyr)

file_path <- "FR_GPA_by_Inst_data.csv"
data <- read.csv(file_path)

data_cleaned <- data %>%
  select(Campus, Fall.Term, Measure.Names, Measure.Values) %>%
  filter(!is.na(Measure.Values)) %>%
  mutate(Measure.Values = as.numeric(as.character(Measure.Values)))

riverside_data <- data_cleaned %>%
  filter(grepl("Riverside", Campus, ignore.case = TRUE),
         grepl("GPA", Measure.Names, ignore.case = TRUE))

riverside_avg_gpa <- riverside_data %>%
  group_by(Fall.Term) %>%
  summarise(Average_GPA = mean(Measure.Values, na.rm = TRUE))

campus_avg_gpa <- data_cleaned %>%
  filter(grepl("GPA", Measure.Names, ignore.case = TRUE)) %>%
  group_by(Campus) %>%
  summarise(Average_GPA = mean(Measure.Values, na.rm = TRUE))

top_campus <- campus_avg_gpa %>%
  filter(Average_GPA == max(Average_GPA))

ggplot(riverside_data, aes(x = Measure.Values)) +
  geom_histogram(binwidth = 0.1, fill = "red", color = "black", alpha = 0.7) +
  labs(title = "GPA Distribution at Riverside Campus",
       x = "GPA",
       y = "Frequency") +
  theme_minimal() +
  theme(plot.title = element_text(hjust = 0.5))

filtered_data <- subset(data, Campus %in% c("Riverside", "Berkeley") 
                & Measure.Names == "Enrl GPA" & !is.na(Measure.Values))

riverside_gpa <- filtered_data$Measure.Values[filtered_data$Campus == "Riverside"]
berkeley_gpa <- filtered_data$Measure.Values[filtered_data$Campus == "Berkeley"]

t_test_result <- t.test(riverside_gpa, berkeley_gpa, var.equal = FALSE)

print("Two-Sample t-Test Results:")
print(t_test_result)

ggplot(filtered_data, aes(x = Campus, y = Measure.Values, fill = Campus)) +
  geom_boxplot() +
  labs(title = "Comparison of Average GPA: Riverside vs. Berkeley",
       x = "Campus", y = "GPA") +
  theme_minimal() +
  scale_fill_brewer(palette = "Set2") +
  theme(legend.position = "none")


var(riverside_gpa)
var(berkeley_gpa)

length(riverside_gpa)
length(berkeley_gpa)

p<- var(riverside_gpa)/length(riverside_gpa)+var(berkeley_gpa)/length(berkeley_gpa)
print(p)
q<-sqrt(p)
print(q)
0.05/0.003

tinytex::install_tinytex()

