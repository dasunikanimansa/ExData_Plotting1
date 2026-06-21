data <- read.table("household_power_consumption.txt",
                   header = TRUE,
                   sep = ";",
                   na.strings = "?",
                   stringsAsFactors = FALSE)

data$Date <- as.Date(data$Date, "%d/%m/%Y")

subset_data <- subset(data,
                      Date == "2007-02-01" | Date == "2007-02-02")

subset_data$Datetime <- strptime(paste(subset_data$Date, subset_data$Time),
                                 "%Y-%m-%d %H:%M:%S")

png("plot4.png", width = 480, height = 480)

par(mfrow = c(2, 2))

# 1. Top-left
plot(subset_data$Datetime,
     subset_data$Global_active_power,
     type = "l",
     xlab = "",
     ylab = "Global Active Power")

# 2. Top-right
plot(subset_data$Datetime,
     subset_data$Voltage,
     type = "l",
     xlab = "datetime",
     ylab = "Voltage")

# 3. Bottom-left
plot(subset_data$Datetime,
     subset_data$Sub_metering_1,
     type = "l",
     xlab = "",
     ylab = "Energy sub metering")

lines(subset_data$Datetime,
      subset_data$Sub_metering_2,
      col = "red")

lines(subset_data$Datetime,
      subset_data$Sub_metering_3,
      col = "blue")

legend("topright",
       legend = c("Sub_metering_1", "Sub_metering_2", "Sub_metering_3"),
       col = c("black", "red", "blue"),
       lty = 1,
       bty = "n")

# 4. Bottom-right
plot(subset_data$Datetime,
     subset_data$Global_reactive_power,
     type = "l",
     xlab = "datetime",
     ylab = "Global Reactive Power")

dev.off()