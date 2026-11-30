# Premier League Analytics Project

## Overview
This portfolio project showcases my data analytics skills by analyzing Premier League matches from the 2010/11 through 2019/20 seasons.

The goal is to identify trends and patterns in team performance, match outcomes, and how the league has changed throughout the decade.

## Analysis Questions
1. Which teams were the most consistent in points earned and goals scored across the decade?
2. Did Premier League matches become more attack-oriented throughout the decade?
3. Which match statistics are most associated with winning?
4. How large was home-field advantage, and how did it change throughout the decade?
5. Did Premier League matches become more or less competitive throughout the decade?

## Dataset
- **Source:** [Football-Data.co.uk](https://www.football-data.co.uk/)
- **Time Period:** 2010/11 - 2019/20 Premier League Seasons
- **Size:** 3,800 Rows and 22 Columns (Cleaned Dataset)
- **Structure:** Each row represents a specific match
- **Key Fields:** Match Dates + Teams + Results + Goals + Shots + Shots on Target + Fouls + Corners + Red/Yellow Cards

## Tools Used
- **Excel:** Inspecting the raw datasets
- **Visual Studio Code:** Development environment
- **Jupyter Notebook:** Documenting and running the cleaning process
- **Python/Pandas:** Data cleaning and transformation
- **SQLite & SQL:** Data storage and analysis
- **Tableau:** Data visualization

## Project Workflow
1. Collected and inspected the match data for the ten Premier League seasons.
2. Cleaned and combined the data using Python.
3. Loaded the cleaned dataset into a SQLite database.
4. Used SQL queries to answer analysis questions.
5. Exported query results and created visualizations in Tableau.

## Key Findings
- **Team Consistency:** Among teams that played all ten seasons, Arsenal was the most consistent team in regards to both points earned and goals scored.
- **Attacking Trends:** Matches stayed relatively similar attacking wise throughout the decade.
- **Winning Statistics:** Winning teams recorded more shots, shots on target, and corners as opposed to the losing teams.
- **Home-Field Advantage:** Home teams consistently won more often than away teams in every season.
- **Competitiveness:** The points gap between the top and bottom teams widened throughout the decade.

## Repository Contents
| Folder/File | Contents |
|---|---|
| `data/raw/` | Original data for each season |
| `data/cleaned/` | Cleaned dataset used for analysis |
| `database/` | SQLite database |
| `notebooks/` | Python data-cleaning notebook |
| `results/` | Query results exported as CSV files |
| `scripts/` | Python script for creating the database |
| `sql/` | SQL analysis queries |
| `tableau/` | Tableau workbook |
| `analysis.md` | Detailed analysis report |

## Order to Explore
To run the code, download or clone the repository and keep the folder structure intact. Python, pandas, Jupyter support, and a SQLite-compatible tool are required. 

| File | Description | How to Open or Run |
|---|---|---|
| `data/raw/` | Review the raw data for each season | Open on GitHub or in Excel |
| `notebooks/data_cleaning.ipynb` | Review the data cleaning process | View on GitHub, or open in VS Code, select a Python kernel, and click Run All |
| `data/cleaned/premier_league_cleaned_data.csv` | Review the cleaned data | Open on GitHub or in Excel |
| `scripts/create_database.py` | Review the database creation process | View on GitHub, or open in VS Code and run `python create_database.py` from the terminal inside the `scripts/` folder |
| `database/premier_league.db` | Review the database contents | Download and open in a SQLite-compatible tool |
| `sql/queries.sql` | Review the analysis queries | Open in VS Code, connect to `premier_league.db`, select a complete query, right-click, and select Run Selected Query |
| `results/` | Review the query results | Open on GitHub or in Excel |
| `tableau/Premier-League-Analytics.twbx` | Review the visualizations | Download and open in Tableau |
| `analysis.md` | Review the full analysis | Open on GitHub |

## Notes and Considerations
- **Original Data Access:** Some links on the source website required removing extra URL path segments to access the season CSV files. I already downloaded these files and included them in `data/raw/`, so this step is only needed if downloading directly from the website and encountering the same issue.
- **Data Consistency:** Shots on target dropped sharply between the 2012/13 and 2013/14 seasons. The cause could not be confirmed, so comparisons across this change should be interpreted cautiously.

## AI Usage
I used ChatGPT to help organize the README template, check grammar, and review portions of the code. I reviewed its suggestions and decided which changes to include.

## Full Report
For detailed methods, visualizations, and findings, read the [Full Analysis Report](analysis.md)
