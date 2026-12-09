library(DBI)
library(RSQLite)
library(ggplot2)

project_folder <- "C:/Users/echec/Desktop/nhb-website-analytics"

database_path <- file.path(
  project_folder, "data", "website_analytics.db"
)

file.exists(database_path)

con <- dbConnect(
  SQLite(),
  dbname = database_path,
  flags = RSQLite::SQLITE_RO
)

query_path <- file.path(
  project_folder, "sql", "07_floor_plan_ips.sql"
)

query <- paste(
  readLines(query_path, warn=FALSE),
  collapse = "\n"
)

floor_plan_results <- dbGetQuery(con, query)
dbDisconnect(con)
head(floor_plan_results)

floor_plan_results$floor_plan <- sub(
  "^GET /floor-plans/",
  "",
  floor_plan_results$request
)

floor_plan_results$floor_plan <- sub(
  "\\.html HTTP/.*$",
  "",
  floor_plan_results$floor_plan
)

floor_plan_results$floor_plan <- tools::toTitleCase(
  gsub("-", " ", floor_plan_results$floor_plan)
)

head(floor_plan_results)



top_10 <- head(floor_plan_results, 10)

floor_plan_chart <- ggplot(
  top_10,
  aes(
    x = reorder(floor_plan, request_count),
    y = request_count
  )
) +
  geom_col(fill = "#326B80") +
  coord_flip() +
  labs(
    title = "Most requested floor plans",
    subtitle = "December 7-8, 2026 | Common bot keywords excluded",
    x = NULL,
    y = "Successful page requests",
    caption = "Requests are not unique visitors. Basic bot filtering may miss automation."
  ) + 
  theme_minimal(base_size = 12)

print(floor_plan_chart)

charts_folder <- file.path(project_folder, "charts")

dir.create(charts_folder, showWarnings = FALSE)

ggsave(
  filename = file.path(charts_folder, "top_floor_plans.png"),
  plot = floor_plan_chart,
  width = 9,
  height = 6,
  units = "in",
  dpi = 300
)

















