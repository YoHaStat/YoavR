# R for Beginners 
# שבוע 1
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
