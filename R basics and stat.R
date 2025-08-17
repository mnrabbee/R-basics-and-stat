library(tidyverse)
library(ggplot2)

#data link: https://tinyurl.com/bio304-possums-csv


#loading data

possums <- read.csv("https://tinyurl.com/bio304-possums-csv")

view(possums)

#checking the data type

str(possums)

typeof(possums)

dim(possums) #dimensions 

names(possums) #checking the col names

colnames(possums) #checking the col names

length(possums)


count(possums, sex) #count the number of male and female possums

count(possums, Pop, sex) 
count(possums, sex, Pop)
count(possums, age)

possums %>%
  group_by(age)%>%
  arrange(age) #-age or arrange(desc(age)) produce output in descending order

ggplot(possums) + geom_bar(aes(x = sex, color = sex, fill = sex)) 

ggplot(data = possums, mapping = aes(x = sex, fill = sex, color = sex)) +
  geom_bar() +
  theme_bw()+
  scale_x_discrete(labels = c("f" = "Female", "m" = "Male")) +
  scale_fill_discrete(labels = c("Female", "Male")) +
  scale_color_discrete(labels = c("Female", "Male")) +
  labs(x = "sex", y = "Count", title = "Number of Female vs Male")#produce same graph, but with extra aesthetics 

ggplot(data = possums, mapping = aes(x = Pop, fill = sex, color = sex)) +
  geom_bar() 

ggplot(data = possums, mapping = aes(x = skullw)) +
  geom_histogram(bins = 20) 

#creating histograms for taill and totlngth
ggplot(data = possums, mapping = aes(x = totlngth)) +
  geom_histogram(bins = 20) 

#scatterplot

#creating histograms for taill and totlngth
ggplot(data = possums, mapping = aes(x = totlngth, y =taill, color = Pop, shape = sex)) +
  geom_point(size = 3, alpha = 0.75)+
  labs(x = "Total length", y = "Tail length")
























