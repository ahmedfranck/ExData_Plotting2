data_dir <- Sys.getenv("NEI_DATA_DIR", ".")
NEI <- readRDS(file.path(data_dir, "summarySCC_PM25.rds"))
SCC <- readRDS(file.path(data_dir, "Source_Classification_Code.rds"))

coal_scc <- unique(SCC$SCC[grepl("Coal", SCC$EI.Sector, ignore.case = TRUE)])
coal <- NEI[NEI$SCC %in% coal_scc, ]
coal_totals <- aggregate(Emissions ~ year, data = coal, FUN = sum)

png("plot4.png", width = 480, height = 480)
plot(coal_totals$year, coal_totals$Emissions / 1000,
     type = "o", pch = 19, lwd = 2, col = "darkorange3",
     xaxt = "n", xlab = "Year",
     ylab = expression("Emissions (thousand tons of " * PM[2.5] * ")"),
     main = expression("U.S. Coal Combustion-related " * PM[2.5] * " Emissions"))
axis(1, at = coal_totals$year)
grid()
dev.off()
