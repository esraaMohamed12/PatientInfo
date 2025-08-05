
dir.create("raw_data")
dir.create("clean_data")
dir.create("scripts")
dir.create("results")
dir.create("plots")

patient_data <- read_csv("../raw_data/patient_info.csv")

str(patient_data)
summary(patient_data)

patient_data$SmokingBinary <- ifelse(tolower(patient_data$smoker) == "yes", 1, 0)


write.csv(patient_data, "clean_data/patient_info_clean.csv", row.names = FALSE)

head(patient_data)
print(head(patient_data))
