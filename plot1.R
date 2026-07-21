data_dir <- Sys.getenv("NEI_DATA_DIR", ".")
NEI <- readRDS(file.path(data_dir, "summarySCC_PM25.rds"))

total_emissions <- aggregate(Emissions ~ year, data = NEI, FUN = sum)

png("plot1.png", width = 480, height = 480)
barplot(total_emissions$Emissions / 10^6,
        names.arg = total_emissions$year,
        col = "steelblue",
        main = expression("Total U.S. " * PM[2.5] * " Emissions, 1999-2008"),
        xlab = "Year",
        ylab = expression("Emissions (million tons of " * PM[2.5] * ")"))
dev.off()
