library(dplyr)

features <- read.table("UCI HAR Dataset/features.txt", stringsAsFactors = FALSE)
activities <- read.table("UCI HAR Dataset/activity_labels.txt", stringsAsFactors = FALSE)

x_train <- read.table("UCI HAR Dataset/train/X_train.txt")
y_train <- read.table("UCI HAR Dataset/train/y_train.txt")
subject_train <- read.table("UCI HAR Dataset/train/subject_train.txt")

x_test <- read.table("UCI HAR Dataset/test/X_test.txt")
y_test <- read.table("UCI HAR Dataset/test/y_test.txt")
subject_test <- read.table("UCI HAR Dataset/test/subject_test.txt")

colnames(x_train) <- features$V2
colnames(x_test) <- features$V2
colnames(y_train) <- "Activity"
colnames(y_test) <- "Activity"
colnames(subject_train) <- "Subject"
colnames(subject_test) <- "Subject"

train_data <- cbind(subject_train, y_train, x_train)
test_data <- cbind(subject_test, y_test, x_test)

all_data <- rbind(train_data, test_data)

mean_std_columns <- grep("mean\\(\\)|std\\(\\)", features$V2)
selected_data <- all_data[, c(1, 2, mean_std_columns + 2)]

selected_data$Activity <- activities[selected_data$Activity, 2]

names(selected_data) <- gsub("^t", "Time", names(selected_data))
names(selected_data) <- gsub("^f", "Frequency", names(selected_data))
names(selected_data) <- gsub("Acc", "Accelerometer", names(selected_data))
names(selected_data) <- gsub("Gyro", "Gyroscope", names(selected_data))
names(selected_data) <- gsub("Mag", "Magnitude", names(selected_data))
names(selected_data) <- gsub("BodyBody", "Body", names(selected_data))

tidy_data <- selected_data %>%
  group_by(Subject, Activity) %>%
  summarise_all(mean)

write.table(tidy_data, "tidy_data.txt", row.names = FALSE)