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