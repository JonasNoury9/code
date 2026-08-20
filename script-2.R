library(tidyverse)

set.seed(123)

hist_p <- diamonds |>
	slice_sample(n = 50000) |>
	ggplot(aes(x = carat)) +
	geom_histogram(binwidth = 0.1, boundary = 0, color = "white") +
	labs(
		title = "Carat Weight Among 50,000 Diamonds",
		x = "Carat weight",
		y = "Number of diamonds"
	)

ggsave(plot = hist_p, file = "diamonds.png")
