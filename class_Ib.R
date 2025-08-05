#Task 1, creating subfolders 

dir.create("raw_data") 
dir.create("clean_data") 
dir.create("scripts") 
dir.create("results") 

#Patient's information inspection 

data <- read.csv(file.choose())
View(data)
summary(data)
str(data)


#identifying incorrect data types 

class(data$patient_id)
class(data$age)
class(data$gender)
class(data$diagnosis)
class(data$bmi)
class(data$smoker)

#converting Gender, Diagnosis, and Smoker into factors
gender_fac <- as.factor(data$gender)
class(Gender_fac)

diagnosis_fac <- as.factor(data$diagnosis)
class(diagnosis_fac)

smoker_fac <- as.factor(data$smoker)
class(smoker_fac)

#Creating new variable for smoking as 1 for yes and 0 for no
smoker_fac <- ifelse(data$smoker == "Yes", 1, 0)
View(smoker_fac)

#save the cleaned data
write.csv(data, file = "clean_data/patient_info_clean.csv")
