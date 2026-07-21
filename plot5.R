data_dir <- Sys.getenv("NEI_DATA_DIR", ".")
NEI <- readRDS(file.path(data_dir, "summarySCC_PM25.rds"))
SCC <- readRDS(file.path(data_dir, "Source_Classification_Code.rds"))

vehicle_scc <- unique(SCC$SCC[grepl("Vehicle", SCC$SCC.Level.Two,
                                    ignore.case = TRUE)])
baltimore_vehicles <- NEI[NEI$fips == "24510" & NEI$SCC %in% vehicle_scc, ]
vehicle_totals <- aggregate(Emissions ~ year, data = baltimore_vehicles, FUN = sum)

png("plot5.png", width = 480, height = 480)
plot(vehicle_totals$year, vehicle_totals$Emissions,
     type = "o", pch = 19, lwd = 2, col = "navy",
     xaxt = "n", xlab = "Year",
     ylab = expression("Emissions (tons of " * PM[2.5] * ")"),
     main = expression("Baltimore Motor Vehicle " * PM[2.5] * " Emissions"))
axis(1, at = vehicle_totals$year)
grid()
dev.off()
