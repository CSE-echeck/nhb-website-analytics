library(DBI)
library(RSQLite)
library(ggplot2)

project_folder <- "C:/Users/echec/Desktop/nhb-website-analytics"

database_path <- file.path(
  project_folder, "data", "website_analytics_extended.db"
)

query_path <- file.path(
  project_folder, "sql", "17_floor_plan_contact_rates.sql"
)

query <- paste(
  readLines(query_path, warn = FALSE),
  collapse = "\n"
)

con <- dbConnect(
  SQLite(),
  dbname = database_path,
  flags = RSQLite::SQLITE_RO
)

contact_results <- dbGetQuery(con, query)

dbDisconnect(con)

head(contact_results)

contact_results$floor_plan <- sub(
  "^GET /floor-plans/", "", contact_results$request
)

contact_results$floor_plan <- sub(
  "\\.html HTTP/.*$", "", contact_results$floor_plan
)

contact_results$floor_plan <- tools::toTitleCase(
  gsub("-", " ", contact_results$floor_plan)
)

# Label plans with at least one matching contact-page request
label_data <- subset(contact_results, contact_pairs > 0)

label_data$label <- paste0(
  label_data$floor_plan,
  " (", label_data$contact_pairs,
  "/", label_data$audience_pairs, ")"
)

# Create the scatter plot
contact_chart <- ggplot(
  contact_results,
  aes(x = audience_pairs, y = contact_overlap_pct)
) +
  geom_point(
    aes(size = contact_pairs),
    color = "#326B80",
    alpha = 0.8
  ) +
  geom_text(
    data = label_data,
    aes(label = label),
    nudge_y = 0.8,
    size = 3,
    check_overlap = TRUE
  ) +
  scale_size_continuous(
    name = "Pairs with later\ncontact request",
    range = c(3, 9)
  ) +
  scale_y_continuous(
    labels = function(x) paste0(x, "%"),
    expand = expansion(mult = c(0.08, 0.2))
  ) +
  labs(
    title = "Floor-plan audience and contact-page overlap",
    subtitle = "December 10–16, 2026 | Contact request within 30 minutes",
    x = "Distinct IP/browser combinations viewing the plan",
    y = "Share with a later contact-page request",
    caption = paste(
      "Labels show matching pairs / audience pairs; some labels may be omitted.",
      "Exploratory export; possible 10,000-row cap. Basic bot filtering.",
      "IP/browser combinations are not confirmed people; contact views are not inquiries.",
      sep = "\n"
    )
  ) +
  theme_minimal(base_size = 12) +
  theme(
    plot.caption = element_text(hjust = 0),
    panel.grid.minor = element_blank()
  )

print(contact_chart)

charts_folder <- file.path(project_folder, "charts")

dir.create(charts_folder, showWarnings = FALSE)

ggsave(
  filename = file.path(
    charts_folder, "floor_plan_contact_overlap.png"
  ),
  plot = contact_chart,
  width = 12,
  height = 8,
  units = "in",
  dpi = 300
)

