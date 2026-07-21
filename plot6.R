data_dir <- Sys.getenv("NEI_DATA_DIR", ".")
NEI <- readRDS(file.path(data_dir, "summarySCC_PM25.rds"))
SCC <- readRDS(file.path(data_dir, "Source_Classification_Code.rds"))

vehicle_scc <- unique(SCC$SCC[grepl("Vehicle", SCC$SCC.Level.Two,
                                    ignore.case = TRUE)])
city_vehicles <- NEI[NEI$fips %in% c("24510", "06037") &
                     NEI$SCC %in% vehicle_scc, ]
city_totals <- aggregate(Emissions ~ year + fips, data = city_vehicles, FUN = sum)
city_totals$city <- factor(city_totals$fips,
                           levels = c("24510", "06037"),
                           labels = c("Baltimore City", "Los Angeles County"))

png("plot6.png", width = 480, height = 480)
par(mfrow = c(2, 1), mar = c(4, 4.5, 3, 1))
colors <- c("navy", "firebrick3")
for (i in seq_along(levels(city_totals$city))) {
        city_name <- levels(city_totals$city)[i]
        d <- city_totals[city_totals$city == city_name, ]
        change <- 100 * (tail(d$Emissions, 1) / d$Emissions[1] - 1)
        plot(d$year, d$Emissions, type = "o", pch = 19, lwd = 2,
             col = colors[i], xaxt = "n", xlab = "Year",
             ylab = expression("Emissions (tons of " * PM[2.5] * ")"),
             main = sprintf("%s (%+.1f%%, 1999-2008)", city_name, change))
        axis(1, at = d$year)
        grid()
}
dev.off()
