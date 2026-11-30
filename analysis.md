# Premier League Analysis Report

## Introduction
This report analyzes Premier League matches from the 2010/11 through 2019/20 seasons to investigate team consistency, attacking trends, match statistics associated with winning, home-field advantage, and the competitiveness of the league throughout the decade.

The analysis found that Arsenal was the most consistent in points earned and goals scored among teams that played in all ten seasons. Home teams won more frequently than away teams, and winning teams averaged more shots and shots on target than losing teams. Throughout the decade, the points gap between the top and bottom teams grew, with no clear evidence that the league became more attack-oriented.

For project files, tools used, and instructions for exploring the repository, review the [README](README.md) file.

## Data Source & Scope
The data was collected from [Football-Data.co.uk](https://www.football-data.co.uk/) as ten separate CSV files, each covering a specific season from the 2010/11 through 2019/20 Premier League seasons.

Each row represents one match and includes the match statistics. The analysis focuses on league matches within these ten seasons.

## Data Cleaning and Preparation
I used Python and pandas in a Jupyter Notebook to clean and prepare the ten season datasets for analysis. This included:

1. Reviewed the 71 columns in the 2010/11 dataset and selected 21 relevant fields for the analysis, including the match dates, teams, results, goals, shots, fouls, corners, and cards.
2. Confirmed that all nine remaining season datasets contained the same 21 selected fields.
3. Checked the number of rows in each season dataset and removed one completely blank row from the 2014/15 dataset, leaving 380 rows per dataset representing 380 matches per season.
4. Added a `Season` column to identify which season each match belonged to.
5. Combined all ten season datasets into one dataset.
6. Checked the combined dataset for missing values and duplicate rows and found none.
7. Converted the `Date` column to a datetime format.
8. Exported the cleaned dataset as a CSV file and reloaded it to verify that it saved correctly.
9. Loaded the cleaned dataset into a SQLite database for SQL analysis.

The final cleaned dataset contains 3,800 rows and 22 columns.

## Analysis and Results
### 1. Which teams were the most consistent in points earned and goals scored across the decade?
#### Method
I used SQL to calculate each team's total points and goals scored per season. To compare consistency, I included only the teams that played in all ten seasons. I calculated each team's average points and goals scored per season, then measured how far each season's totals were from those averages using mean absolute deviation. A lower mean absolute deviation indicates more consistent performance across seasons. Points and goals scored were evaluated separately.

#### Visualization
<img width="2824" height="1370" alt="Q1-Points Consistency" src="https://github.com/user-attachments/assets/caf62c9b-5138-47b1-9fd2-6051c433b8ef" />
<img width="2824" height="1370" alt="Q1-Goal Consistency" src="https://github.com/user-attachments/assets/53e65e43-4fc9-4212-b6a3-e9d622fa704e" />

I chose horizontal bar charts for both points earned and goals scored because they make it easy to compare consistency across teams. The bars are sorted from lowest to highest mean absolute deviation to show the teams from most to least consistent.

#### Findings
- Arsenal was the most consistent team in both points earned and goals scored among teams that played in all ten seasons. Its mean absolute deviation was 4.60 points and 4.32 goals, meaning its seasonal totals stayed closest to its own averages.
- Tottenham was the second-most consistent team in points earned, while Everton ranked second in goals scored.
- Liverpool had the highest mean absolute deviation in both measures, indicating they were the least consistent across seasons.

#### Issues and Considerations
The comparison includes only teams that played in all ten seasons. Also, being more consistent means a team’s points or goals stayed closer to its own average across seasons, not that it performed better every season.

### 2. Did Premier League matches become more attack-oriented throughout the decade?
#### Method
I used SQL to calculate the average goals, shots, and shots on target per match for each season. For each measure, I combined the home and away teams' totals before calculating the seasonal average.

#### Visualization
<img width="2826" height="1478" alt="Q2-Attacking Trends" src="https://github.com/user-attachments/assets/8f50edac-c3e2-4bc9-9686-2e38a635b492" />

I chose three separate line charts because they make it easy to identify trends and changes in the three fields across the ten seasons.

#### Findings
- Average goals per match remained relatively stable, ranging from 2.57 to 2.82 across the ten seasons.
- Average shots per match ranged from 24.45 to 26.88, with no sustained upward trend.
- Average shots on target dropped sharply between 2012/13 and 2013/14, then remained relatively stable.
- Overall, these measures showed no clear evidence that the Premier League became more attack-oriented throughout the decade.

#### Issues and Considerations
Average shots on target per match dropped from 14.24 in 2012/13 to 8.92 in 2013/14. This could reflect a change in how the statistics were recorded, but the cause could not be confirmed. So, comparisons across this change should be interpreted cautiously and not be taken as evidence that matches became less attack-oriented.

### 3. Which match statistics are most associated with winning?
#### Method
I used SQL to compare the average shots, shots on target, corners, fouls, yellow cards, and red cards recorded by winning and losing teams. I combined home and away team statistics and grouped them by match result, excluding draws. I selected these statistics to compare attacking activity and discipline between winning and losing teams.

#### Visualization
<img width="2796" height="1318" alt="Q3-Attacking Factors" src="https://github.com/user-attachments/assets/2fd184a1-c383-406d-a9a3-f69bd327c776" />
<img width="2796" height="1318" alt="Q3-Disciplinary Factors" src="https://github.com/user-attachments/assets/29fbc5ef-f7e8-459a-8557-9748cada3916" />

I chose grouped horizontal bar charts because they make it easy to compare winning and losing teams' averages for each statistic. I separated attacking and disciplinary statistics into two charts to make the differences in each group easier to identify.

#### Findings
- Winning teams averaged more shots (14.47 vs. 11.09) and shots on target (6.48 vs. 3.99) per match than losing teams.
- Winning teams also averaged more corners, although the difference was smaller (5.66 vs. 5.03).
- Losing teams averaged slightly more fouls (10.75 vs. 10.51), yellow cards (1.68 vs. 1.49), and red cards (0.11 vs. 0.04).
- Overall, winning teams showed greater attacking activity, while losing teams recorded more disciplinary incidents.

#### Issues and Considerations
These comparisons show differences between winning and losing teams, but do not prove that any statistic caused the result. Draws were excluded, and the unconfirmed change in shots-on-target recording noted in question 2 also affects this measure's interpretation.

### 4. How significant was home-field advantage, and how did it change throughout the decade?
#### Method
I used SQL to calculate the percentage of matches ending in home wins, away wins, and draws for each season. I also calculated the average goals scored by home and away teams per match. I compared these measures across all ten seasons to determine the size of home-field advantage and how it changed throughout the decade.

#### Visualization
<img width="2824" height="1318" alt="Q4-Home Field Results" src="https://github.com/user-attachments/assets/22b79997-3279-438b-9fee-0a4aa712e575" />
<img width="2824" height="1318" alt="Q4-Home Field Goals" src="https://github.com/user-attachments/assets/7d785503-b7a9-4374-a540-de9f6db13dcb" />

I chose two separate line charts because they make it easy to compare match outcomes and average goals across the ten seasons. Separating percentages and goal averages keeps the different measures clear while showing how home and away results changed over time.

#### Findings
- Home teams won more often than away teams in every season. Home win percentages ranged from 41.32% to 49.21%, while away win percentages ranged from 23.68% to 33.68%.
- Home teams scored more goals per match in every season, averaging between 1.47 and 1.62 goals compared with 1.09 to 1.25 for away teams.
- Overall, home-field advantage remained present throughout the decade, with home teams consistently winning more often and scoring more goals.

#### Issues and Considerations
These comparisons describe home and away results but do not explain what caused the differences.

### 5. Did Premier League matches become more or less competitive throughout the decade?
#### Method
I used SQL to calculate the percentage of matches ending in draws or decided by one goal, along with the average absolute goal difference per match for each season. I also calculated each team's seasonal points and compared the gaps between first and second place and between first and last place. I selected these measures to investigate the competitiveness in individual matches and across the league standings.

#### Visualization
<img width="2826" height="1318" alt="Q5-Match Competitiveness" src="https://github.com/user-attachments/assets/9f030941-58a3-433c-8a52-ef7d9a3d0c47" />
<img width="2824" height="1318" alt="Q5-Legaue Competitiveness" src="https://github.com/user-attachments/assets/730b6c53-da0c-4245-b31d-56607e3c9e82" />

I chose two separate line charts because they make it easy to see how match results and points gaps changed across the ten seasons. One focuses on how close individual matches were, while the other compares the gaps between teams in the league standings.

#### Findings
- Matches decided by one goal ranged from 33.95% to 40.53%, with no steady increase or decrease throughout the decade.
- Draws became less common overall, falling from 29.21% in 2010/11 to as low as 18.68% in 2018/19 but then rising to 24.21% in 2019/20.
- The average goal difference per match increased from 1.28 to 1.45 across the decade, suggesting matches became slightly less close overall.
- The points gap between first and last place widened from 47 to 78 points, reaching its highest value of 82 points in 2018/19.
- The points gap between first and second place ranged from 0 to 19 points, with no steady trend toward closer or less competitive title races.
- Overall, the gap between the top and bottom teams widened, while individual match results and title races showed mixed trends in competitiveness.

#### Issues and Considerations
These measures describe how close scores and points totals were, but do not explain why competitiveness changed between seasons.

## Conclusion
Although individual Premier League matches remained relatively similar throughout the decade, the widening gap between teams at the top and bottom of the league suggests that competitiveness at the match level does not necessarily reflect competitiveness across the league as a whole.

Further analysis could explore how factors such as team spending, squad quality, and managerial changes contributed to differences in team performance. Expanding the dataset to include more recent seasons could also help determine whether the trends identified in this analysis have continued or changed over time.

## Appendix
The following table describes the 21 columns selected from the original datasets, along with the `Season` column added during data cleaning.

| Column | Description |
| --- | --- |
| Season | Premier League season in which the match was played (added during data cleaning) |
| Date | Date of the match |
| HomeTeam | Name of the home team |
| AwayTeam | Name of the away team |
| FTHG | Full-time home team goals |
| FTAG | Full-time away team goals |
| FTR | Full-time result (H = Home win, D = Draw, A = Away win) |
| HTHG | Half-time home team goals |
| HTAG | Half-time away team goals |
| HTR | Half-time result (H = Home leading, D = Draw, A = Away leading) |
| HS | Home team shots |
| AS | Away team shots |
| HST | Home team shots on target |
| AST | Away team shots on target |
| HF | Home team fouls committed |
| AF | Away team fouls committed |
| HC | Home team corners |
| AC | Away team corners |
| HY | Home team yellow cards |
| AY | Away team yellow cards |
| HR | Home team red cards |
| AR | Away team red cards |

The original dataset's column definitions can be found in Football-Data's [data notes](https://football-data.co.uk/notes.txt).

## AI Usage
ChatGPT was used as a supporting tool throughout the project to assist with developing analysis questions, troubleshooting code, and improving project documentation. AI-generated suggestions were reviewed, tested, and adjusted to ensure they aligned with the project's objectives and findings.
