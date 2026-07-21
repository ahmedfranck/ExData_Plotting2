data_dir <- Sys.getenv("NEI_DATA_DIR", ".")
NEI <- readRDS(file.path(data_dir, "summarySCC_PM25.rds"))

baltimore <- NEI[NEI$fips == "24510", ]
baltimore_totals <- aggregate(Emissions ~ year, data = baltimore, FUN = sum)

png("plot2.png", width = 480, height = 480)
barplot(baltimore_totals$Emissions,
        names.arg = baltimore_totals$year,
        col = "firebrick2",
        main = expression("Baltimore City " * PM[2.5] * " Emissions, 1999-2008"),
        xlab = "Year",
        ylab = expression("Emissions (tons of " * PM[2.5] * ")"))
dev.off()
