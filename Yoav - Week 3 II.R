files_names = dir("Yoav/stroop_data")
df = data.frame()

for(i in files_names){
temp_data = read.csv(paste0("Yoav/stroop_data/", i))
df = rbind(df, temp_data)
}
library(dplyr)
df |>
  count(subject)
df|>
  count(condition)

sum(is.na(df$rt))
mean(is.na(df$rt))

library(dplyr)
library(ggplot2)

df|>
  filter(condition == "congruent")|>
  ggplot(aes(x = rt))+
  geom_histogram()

df|>
  filter(condition == "incongruent")|>
  ggplot(aes(x = rt))+
  geom_histogram()

irreg_rt = function(rt){
  x = mean(rt) + 2 * sd(rt) 
  return(rt > x)
}
irreg_rt(df$rt)

Weird_rt = c()
sub = unique(df$subject)
for(i in sub){
  sub_rt = df$rt [df$subject == i]
  Weird_rt = c(Weird_rt, irreg_rt(sub_rt))
} 
df = cbind(df, Weird_rt)

df |>
  group_by(subject) |>
  filter(Weird_rt == TRUE) |>
  count() |>
  print()


df|>
  filter(Weird_rt == FALSE, condition == "congruent")|>
  ggplot(aes(x = rt))+
  geom_histogram()

df|>
  filter(Weird_rt == FALSE, condition == "incongruent")|>
  ggplot(aes(x = rt))+
  geom_histogram()