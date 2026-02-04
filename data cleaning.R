#install library package
install.packages("tidyverse")
#call library package
library(tidyverse)
#these are builtin datasets for practice
data()
#look over dataset
View(starwars)

#variable types
#glimpse show data in vertical format, with some information about it like data type of variables and also data look ups
glimpse(starwars)

#factor data type includes ordinal variables like small, medium, and large
#we can use class function to the column of dataset to know the class of it
# $ sign is used to call the column of dataset
class(starwars$gender)

#to check the destinct values available in the dataset of any column, you can use unique function
unique(starwars$gender)
#the output gives "masculine', faminine and NA, it means there is dirty data or missing data as well, which need to be cleaned.

# data type conversion of a variable
starwars$gender <- as.factor(starwars$gender)
#check the current datatype.
class(starwars$gender)
#to check the uniqueness 
unique(starwars$gender)
#another way to find distinct data are levels for vector as factor is vector.
levels(starwars$gender)

#as factor is for ordinal datatypes, we can change the order of levels
starwars$gender <- factor((starwars$gender),levels = c("masculine","feminine"))
levels(starwars$gender)


#now we can select the variable of dataset, when we have large dataset, where all the columns are not important
#check the name of fields
names(starwars)

#to see some specific variables names from large datasets
starwars %>% 
  select(name, height, ends_with("color")) %>% names()

#to see records of those variables
starwars %>% select(name,height,ends_with("color"))

#filter observations
#check the distinct values first so you can filter from available values as per you requirements
unique(starwars$hair_color)
#fiter the data and see it
starwars %>% 
  select(name, height,ends_with("color")) %>% 
  filter(hair_color %in% c("blonde","grey","brown") & height <180) 

#missing data - it is most inportant part in data cleaning, what people do in the beginning is they remove all records that have any missing fields
#which is curcial for real world projects and application.
#checking for na values
unique(starwars$height)

#calculating the mean values of it with NA values
mean(starwars$height)
#it gives output NA, as the there are some na value present in observation, so to ignore na value from mean calculation,
mean(starwars$height,na.rm = TRUE)


#check the na values data before removing them as some of them might be imoprtant
starwars %>% 
  select(name, gender,height, ends_with("color")) %>% 
  filter(!complete.cases(.))
# now look in the results, there are some missing value observations, some of them are missing with hair_color, that person might be bald
#some might don't falls in masculine or faminine, so there are different reasons of missing values. 
#lets remove the observations with missing heights
starwars %>% 
  select(name, gender, height, hair_color) %>% 
  filter(!complete.cases(.)) %>% 
  drop_na(height)
#now you can see the observation with no height missing values
starwars %>% 
  select(name, gender, hair_color, height) %>% 
  drop_na(height) %>% 
  view()


#replace the observation of hair color with none, which means no hair 
#mutate is used to create new variable or overwrite existing variables
starwars %>% 
  select(name, gender,height,hair_color) %>% 
  filter(!complete.cases(.)) %>% 
  mutate(hair_color=replace_na(hair_color,"none"))


#duplicate data observations
#distinct removes all the duplicates variables
starwars %>% 
  distinct() %>% 
  view()

#recording variables. i.e exchanging variables value with numeric
starwars %>% 
  select(name, gender)

starwars %>% 
  select(name, gender) %>% 
  mutate(gender = recode(gender,"masculine"=1,"feminine"=2)) %>% 
  view()

#we can store update data into new variable as well
starwars %>% 
  select(name, gender) %>% 
  mutate(gender_coded = recode(gender,"masculine"=1,"feminine"=2)) %>% 
  view()


