a <- 11
b <- 15
sqrt(a^2+b^2)

if (a==b){
  cat("same")
} else if (a < b) {
  cat("a smaller")
} else {
  cat("b smaller")
}

months <- c("jan", "feb", "mar", "apr", "may", "jun", "jul", "aug", "sep", "oct", "nov", "dec")
scores <- c(10, 20, 30, 40, 50, 60, 70, 80, 90, 100, 150, 180)

data_frame <- data.frame(month = months, nBooks = scores)

for (i in 1:length(scores)){
  month <- data_frame[i,1]
  nBooks <- data_frame[i,2]
  
  if((nBooks^2) > 100 & sin(nBooks) > 0){
  cat(month, "both true\n")  
  } else if (nBooks^2 > 100 | sin(nBooks) > 0){
    cat(month, "at least one true\n")  
  } else {
    cat(month,"none true\n")  
  } 
}

index <- scores < 60
low_score_months <- months[index] #use True/false index to index the months


 for (i in 1:20){
   vec <- c(vec, i^2)
   print(i^2)
 }


vec <- vector()
vec_index <- c(T,F,T,F)
vec[vec_index] #index repeats if not the same length

###while-statements
x <- 0
while(x < 5){
  print(x)
  x <- x + 1
} #breaks as soon as while-statement is not fulfilled anymore
#practice:

x <- 40
while (x > 0){
  print(x)
  x <- x-1
}


if(TRUE) #run code; and console "+" means: okay, waiting... what now??
  
  print("definetly") #prints it. It works but it stops; its better to use parentheses {}


j <- 0
i <- 1
while (j < 5) {
  cat("oh no", i, "\n")
  i <- i+1
  if (i == 100) {
    break
  } 
}


repeat #this statement has no stopping condition, do not use it. It NEEDS a break in there. use while, if etc 
  
  
## DAY 2 --------------------------------------------------------------------------

#ifelse
has_high_bloodpressure <- TRUE
ifelse(has_high_bloodpressure, "watch out!", "all good")
vec <- c("Banana", 3, NA)  #here all is character
vec <- list("Banana", 3, NA) #here, it can store different classes. this is unnamed list example
vec[2] #gets the list in the list. 
vec[[2]] #gets the actual object

vec2 <- list(vec, c("A", "B", "C"), 54)
vec2[2]
vec2[[2]]
vec2[[2]][1]

library(dplyr)

#named list
Cosmos <- list(
  name = "Cosmos",
  age = 1,
  likes = c("cucumber", "zoomies")
) #$ thing is new here in the named list. 

Cosmos[[3]] #still works
Cosmos$likes #works too

Cosmos$likes[1]
Cosmos[[3]][1] # double bracket double bracket works as well but wouldnt do it. probably a matter of format, single bracket = give me the list, double bracket = give me the actual thing inside

pets <- list(
  name = c("Penelope", "Thor", "Cosmos", "Louie"),
  type = c("dog", "dog", "cat", "dog"), 
  notes = "pets collected on day 2",
  numpets = 4
) #lists can be very heterogeneous, can have lists inside lists...


pets_df <- data.frame(
  name = c("Penelope", "Thor", "Cosmos", "Louie"),
  type = c("dog", "dog", "cat", "dog")
)

pets_df2 <- data.frame(
  name = c("Penelope", "Thor", "Cosmos", "Louie", "Bess", "Lassie"),
  type = c("dog", "cat", "hamster")
) #if one vector is multiple of another, then R swallows this and repeats the shorter vector! careful!

pets_df2[c("type", "name")] #you can pull columns out like this

dplyr::select(pets_df2, name, type) #this does not need the library(dplyr) function before, no ambiguity of which "select" you wanna use.
#same as:
select(pets_df2, name, type) #requires library loaded

pets_df2 # [row, column]!!!!
class(pets_df2[1:3,])
pets_df2[1:3,]


new_pet <- data.frame(
  name = "George",
  type = "fish"
)

rbind(pets_df2, new_pet) #base r
dplyr::bind_rows(pets_df2, new_pet) #may use it if there is missing data:

new_pet <- data.frame(
  name = "George"
)

rbind(pets_df2, new_pet) #base r complains
dplyr::bind_rows(pets_df2, new_pet) # adds NA where its missing, he also fixes the order of columns!! 
new_pet <- data.frame(
  name = "George",
  type = "fish",
  likes = "escape"
) #run code above: base r complains, in dplyr, new column is introduced and NA-padded for the previous pets.
#column binding: cbind, merge, join from dplyr...
#nrow, ncol... length(df) is the same as ncol. 


#https://swcarpentry.github.io/r-novice-gapminder/02-project-intro.html
getwd()
list.files()
gapminder <- read.csv("gapminder_data.csv")
str(gapminder)
summary(gapminder)
gapminder$country <- as.factor(gapminder$country)
gapminder$continent <- as.factor(gapminder$continent)

#check online if there are vignettes that show how to use a function

levels(gapminder$country)
#or
levels(as.factor(gapminder$country)) #if you dont want to mess with original df
 table(gapminder$country) #how often does each country occur

### PIPES ####################
gapminder$country %>% as.factor() %>% levels() #these are tidyverse pipes 
install.packages("tidyverse")
library(tidyverse)
gapminder$year %>% as.factor() %>% levels() %>% length()
table(gapminder$year)
unique(gapminder$year) #this is not changing the type
unique(gapminder$continent)
table(gapminder$continent)


#using dplyr for exploratory analysis

#ctrl shift m is shortcut for pipe %>% 

gapminder %>% 
  filter(continent == c("Americas", "Oceania")) %>% 
  summarize(
    n_countries = length(unique(country)),
    n_continents = length(unique(continent)),
    first_year = min(year),
    last_year = max(year)
  ) #summarize creates table based on input table with as many variables as i want. output is df  
# in operation %in%
gapminder %>% 
  filter(continent %in% c("Americas", "Oceania")) %>% 
  summarize(
    n_countries = length(unique(country)),
    n_continents = length(unique(continent)),
    first_year = min(year),
    last_year = max(year)
  ) 
x <- data.frame(
  name = c("Jose", "Jse", "jose", "Alex", "Alexa", "Alexander"),
  weight = 1:6
)  
x$cleanname <- NA #good practice to initiate new column and fill it with NAs 
x$cleanname[x$name %in% c("Jose", "Jse", "jose")] <- "Jose"




gapminder %>% 
  group_by(continent) %>% #new!
  summarize(
    n_countries = length(unique(country)),
    n_continents = length(unique(continent)),
    first_year = min(year),
    last_year = max(year),
    min_lifeExp = min(lifeExp),
    max_lifeExp = max(lifeExp),
    avg_lifeExp = mean(lifeExp)
  ) %>% 
  as.data.frame()#output is a tibble. tibbles are specific dfs.

continent_stats <- gapminder %>% 
  filter(continent != "Oceania") %>%
  group_by(continent) %>% #leave out Oceania
  summarize(
    n_countries = length(unique(country)),
    n_continents = length(unique(continent)),
    first_year = min(year),
    last_year = max(year),
    min_lifeExp = min(lifeExp),
    max_lifeExp = max(lifeExp),
    avg_lifeExp = mean(lifeExp)
  ) %>% 
  as.data.frame()

write.csv(continent_stats, "continent_stats.csv", row.names = FALSE) #row names true makes one column 1,2,3,4,...
gapminder %>% 
  group_by(continent, year) %>% 
  summarize(
    avg_lifeExp = mean(lifeExp)
  ) %>%
  arrange(desc(avg_lifeExp)) %>% #this is another tidyverse function
  as.data.frame()
  
gapminder %>% 
  group_by(continent, year) %>% 
  summarize(
    avg_lifeExp = mean(lifeExp)
  ) %>%
  arrange(desc(year),desc(avg_lifeExp)) %>% #this is another tidyverse function, ascending would be default (just arrange(year))
  as.data.frame()

#read about JSON data structure and YAML both of them are interchangeable with r lists, and with each other. If u wanna share list, write it as JSON


##### DAY 3 ############ 
#GIT in Git bash for now
#git init 
#ls
#ls -A

#git repository tracks changes into git repository though staging area
#modifications are added to staging area and then decide if u wanna record it in git repo, which creates entry --> commit

# commit has an ID, message associated. ID automatically, date time automatically, git config has author, message is typed in by me

#commits are like save files in gaming

#two commands are needed: command to add to staging area, and other command that staging will be commit





#### COMMENT version 2
