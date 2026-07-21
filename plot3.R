data_dir <- Sys.getenv("NEI_DATA_DIR", ".")
NEI <- readRDS(file.path(data_dir, "summarySCC_PM25.rds"))

baltimore <- NEI[NEI$fips == "24510", ]
by_type <- aggregate(Emissions ~ year + type, data = baltimore, FUN = sum)
by_type$type <- factor(by_type$type,
                       levels = c("NONPOINT", "POINT", "ON-ROAD", "NON-ROAD"))

png("plot3.png", width = 480, height = 480)
if (requireNamespace("ggplot2", quietly = TRUE)) {
        library(ggplot2)
        p <- ggplot(by_type, aes(x = year, y = Emissions, color = type)) +
                geom_line(linewidth = 1) +
                geom_point(size = 2.5) +
                facet_wrap(~ type, scales = "free_y") +
                scale_x_continuous(breaks = sort(unique(by_type$year))) +
                labs(title = expression("Baltimore City " * PM[2.5] * " Emissions by Source Type"),
                     x = "Year", y = "Emissions (tons)", color = "Source type") +
                theme_bw() +
                theme(legend.position = "none")
        print(p)
} else {
        ## Validation fallback for environments where ggplot2 is unavailable.
        types <- levels(by_type$type)
        par(mfrow = c(2, 2), mar = c(4, 4, 3, 1))
        for (source_type in types) {
                d <- by_type[by_type$type == source_type, ]
                plot(d$year, d$Emissions, type = "o", pch = 19,
                     xlab = "Year", ylab = "Emissions (tons)",
                     main = source_type, xaxt = "n")
                axis(1, at = d$year)
        }
}
dev.off()
