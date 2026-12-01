# R for Beginners 
# שבוע 1 - edited (Week 7)
# ID 031885270
# יואב חיים

subject = c(1, 2, 3, 4, 5, 6)
gender = c("m", "m", "f", "m", "f", "f")
age = c(16, 22, 40, 32, 35, 18)
depression = c(1, 0, 0, 1, 1, 0)
df = data.frame(subject, gender, age, depression)

View(df)
names (df)
head(df, 10)
dim(df)
summary(df)
print(df$subject)
length(df$age)
unique(df$age)
mean(df$age)

colMeans(df[c("age", "depression")])
x = rnorm(100)
hist(x)
hist(df$age) 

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