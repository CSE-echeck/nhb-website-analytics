# Website Traffic Analysis

A Python, SQL, and R project exploring website request logs for
National Home Builders.

## Project goal

Identify which floor-plan pages received the most requests and
examine how filtering likely automated traffic affects their rankings.

## Tools

- Python: Import CSV logs into SQLite and execute saved SQL queries.
- SQL / SQLite: Filter, group, and rank requests.
- R / ggplot2: Visualize floor-plan request counts.

## Dataset

### Exploring contact-page browsing

After basic bot filtering, 14 distinct IP addresses requested the contact page. Two also requested individual floor-plan pages, and only one had a floor-plan request before a contact-page request.

The overlap was too small to meaningfully rank floor plans by their association with contact-page activity. This motivated a broader investigation of pages requested before contact-page visits.

These counts describe IP-level activity within one export, not
confirmed visitor journeys, submitted inquiries, or conversions.

## Extended analysis: floor-plan browsing and contact-page overlap

Analyzed 10,000 exported requests spanning December 10–16, 2026.
The export covers approximately six days; the exact 10,000-row
count suggests a possible export limit, so completeness is uncertain.

Carolina and Willow had similar observed audiences: 46 and 47
distinct IP/browser combinations, respectively. Six of Carolina's
combinations had a contact-page request within 30 minutes after a
plan request (13.0%), compared with two for Willow (4.3%).

These are exploratory associations. IP/browser combinations do not
identify people reliably, and contact-page views do not establish
submitted inquiries. Small counts and basic bot filtering limit
the conclusions.

![Floor-plan audience and contact-page overlap](charts/floor_plan_contact_overlap.png)

### Running the extended analysis

1. Place the export at
   `data/raw/website_logs_7days_2026-12-16.csv`.
2. Run `python check_export.py` to inspect the export.
3. Run `python setup_extended_database.py` to create the extended database.
4. Run:
   `python run_query.py sql/17_floor_plan_contact_rates.sql website_analytics_extended.db`
5. Update `project_folder` in `plot_contact_overlap.R` and run it
   to recreate the chart.