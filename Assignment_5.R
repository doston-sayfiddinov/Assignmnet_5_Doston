install.packages("data.table")
library(data.table)

DT1<-data.table(Student_ID=1:1000,
               Gender=sample(c("Male","Female"),1000,replace=TRUE),
               Nationality=sample(c("Uzbekistan","Korea","Japan","Singapore"),1000,replace=T),
               GPA=rnorm(1000,4,0.02))
DT1

DT2<-data.table(Student_ID=1:1400,
                Age=rnorm(1400,20,2),
                Grade_years=sample(c( "Freshman" , "Sophomore" , "Junior" , "Senior" ),1400,replace=T))
DT2

set.seed(123)

DT1[sample(.N, 50), GPA := NA]
DT1[sample(.N, 30), Gender := NA]
DT1
head(DT1,n=20)

DT2[sample(.N, 70), Age := NA]
DT2[sample(.N, 40), Grade_years := NA]
DT2

setkey(DT1,Student_ID);setkey(DT2,Student_ID)
DT3<-merge(DT1,DT2)
DT3_clean <- DT3[complete.cases(DT3)]
DT3_clean
head(DT3_clean,n=50)


