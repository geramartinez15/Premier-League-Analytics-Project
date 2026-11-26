----- Question 1: Which teams were the most consistent across the decade? (Points) -----

    -- Calculates total points for each team per season
WITH SeasonPoints AS (

    SELECT Season, Team, SUM(Points) AS TotalPoints
    FROM (
        SELECT Season, HomeTeam AS Team,
            CASE
                WHEN FTR = 'H' THEN 3
                WHEN FTR = 'D' THEN 1
                ELSE 0
            END AS Points
        FROM games

        UNION ALL

        SELECT Season, AwayTeam AS Team,
            CASE
                WHEN FTR = 'A' THEN 3
                WHEN FTR = 'D' THEN 1
                ELSE 0
            END AS Points
        FROM games
    )
    GROUP BY Season, Team
), 

    -- Calculates each team's average points and seasons played
TeamAverage AS (
    SELECT Team, COUNT(*) AS SeasonsPlayed, AVG(TotalPoints) AS AveragePoints
    FROM SeasonPoints
    GROUP BY Team
)

    -- Calculates how much each team's points differ from their average
SELECT TeamAverage.Team, SeasonsPlayed, ROUND(AveragePoints, 2) AS AveragePoints, 
    ROUND(AVG(ABS(TotalPoints - AveragePoints)), 2) AS AverageDeviation     -- Calculates average difference from a team's average points
FROM TeamAverage
JOIN SeasonPoints ON TeamAverage.Team = SeasonPoints.Team   -- Combines rows from both temp tables where team name matches
WHERE SeasonsPlayed = 10                                    -- Eliminates any team that was not in the premier league all 10 seasons
GROUP BY TeamAverage.Team, SeasonsPlayed, AveragePoints
ORDER BY AverageDeviation ASC;

----- Question 1: Which teams were the most consistent across the decade? (Goals) -----

    -- Calculates total goals scored for each team per season
WITH SeasonGoals AS (

    SELECT Season, Team, SUM(Goals) AS TotalGoals
    FROM (
        SELECT Season, HomeTeam AS Team, FTHG AS Goals
        FROM games

        UNION ALL

        SELECT Season, AwayTeam AS Team, FTAG AS Goals
        FROM games
    )
    GROUP BY Season, Team
),

    -- Calculates each team's average goals and seasons played
TeamAverage AS (
    SELECT Team, COUNT(*) AS SeasonsPlayed, AVG(TotalGoals) AS AverageGoals
    FROM SeasonGoals
    GROUP BY Team
)
    
    -- Calculates how much each team's goals differ from their average
SELECT TeamAverage.Team, SeasonsPlayed, ROUND(AverageGoals, 2) AS AverageGoals,
       ROUND(AVG(ABS(TotalGoals - AverageGoals)), 2) AS AverageDeviation    -- Calculates average difference from a team's average goals
FROM TeamAverage
JOIN SeasonGoals ON TeamAverage.Team = SeasonGoals.Team
WHERE SeasonsPlayed = 10
GROUP BY TeamAverage.Team, SeasonsPlayed, AverageGoals
ORDER BY AverageDeviation ASC;

-----------------------------------------------------------------------------------------------------
----- Question 2: Did Premier League matches become more attack-oriented throughout the decade? -----
-----------------------------------------------------------------------------------------------------

SELECT Season,
    ROUND(AVG(FTHG + FTAG), 2) AS AverageGoals,          -- Calculates average goals per match between both teams
    ROUND(AVG(HS + "AS"), 2) AS AverageShots,            -- Calculates average shots per match between both teams
    ROUND(AVG(HST + AST), 2) AS AverageShotsOnTarget     -- Calculates average shots on target per match between both teams
FROM games
GROUP BY Season                                          -- Groups games by season to calculate the seasons averages
ORDER BY Season ASC;                                     -- Displays seasons from earliest to latest

--------------------------------------------------------------------------------
----- Question 3: Which match statistics are most associated with winning? -----
--------------------------------------------------------------------------------

    --  Gets match statistics for both home and away teams
WITH MatchStats AS (
    
    SELECT
        CASE
            WHEN FTR = 'H' THEN 'Win'
            WHEN FTR = 'A' THEN 'Loss'
            ELSE 'Draw'
        END AS Result,
        HS AS Shots,
        HST AS ShotsOnTarget,
        HF AS Fouls,
        HC AS Corners,
        HY AS YellowCards,
        HR AS RedCards
    FROM games

    UNION ALL

    SELECT
        CASE
            WHEN FTR = 'A' THEN 'Win'
            WHEN FTR = 'H' THEN 'Loss'
            ELSE 'Draw'
        END AS Result,
        "AS" AS Shots,
        AST AS ShotsOnTarget,
        AF AS Fouls,
        AC AS Corners,
        AY AS YellowCards,
        AR AS RedCards
    FROM games
)

    -- Calculates average match statistics for winners and losers
SELECT Result,
       ROUND(AVG(Shots), 2) AS AverageShots,                    -- Calculates average shots for winning and losing teams
       ROUND(AVG(ShotsOnTarget), 2) AS AverageShotsOnTarget,    -- Calculates average shots on target for winning and losing teams
       ROUND(AVG(Fouls), 2) AS AverageFouls,                    -- Calculates average fouls for winning and losing teams
       ROUND(AVG(Corners), 2) AS AverageCorners,                -- Calculates average corners for winning and losing teams
       ROUND(AVG(YellowCards), 2) AS AverageYellowCards,        -- Calculates average yellow cards given for winning and losing teams
       ROUND(AVG(RedCards), 2) AS AverageRedCards               -- Calculates average red cards given for winning and losing teams
FROM MatchStats
WHERE Result != 'Draw'
GROUP BY Result;

-------------------------------------------------------------------------------------------------------------
----- Question 4: How significant was home-field advantage in the Premier League throughout the decade? -----
-------------------------------------------------------------------------------------------------------------

WITH MatchResults AS (

    SELECT Season,
        CASE WHEN FTR = 'H' THEN 1 ELSE 0 END AS HomeWin,
        CASE WHEN FTR = 'A' THEN 1 ELSE 0 END AS AwayWin,
        CASE WHEN FTR = 'D' THEN 1 ELSE 0 END AS Draw,
        FTHG AS HomeGoals,
        FTAG AS AwayGoals
    FROM games
)

SELECT Season,
    ROUND(AVG(HomeWin) * 100, 2) AS HomeWinPercentage,      -- Calculates the home team win percentage per season
    ROUND(AVG(AwayWin) * 100, 2) AS AwayWinPercentage,      -- Calculates the away team win percentage per season
    ROUND(AVG(Draw) * 100, 2) AS DrawPercentage,            -- Calculates the draw percentage per season
    ROUND(AVG(HomeGoals), 2) AS AverageHomeGoals,           -- Calculates the average home team goals per match per season
    ROUND(AVG(AwayGoals), 2) AS AverageAwayGoals            -- Calculates the average away team goals per match per season
FROM MatchResults
GROUP BY Season
ORDER BY Season ASC;

---------------------------------------------------------------------------------------------------------
----- Question 5: Did Premier League matches become more or less competitive throughout the decade? -----
---------------------------------------------------------------------------------------------------------

    -- Calculates goal differences and identifies close matches, needed for match competitiveness table
WITH MatchResults AS (

    SELECT Season,
        ABS(FTHG - FTAG) AS GoalDifference,
        CASE WHEN ABS(FTHG - FTAG) = 1 THEN 1 ELSE 0 END AS OneGoalMatch,
        CASE WHEN FTR = 'D' THEN 1 ELSE 0 END AS Draw
    FROM games
),

    -- Calculates game competitiveness for each season
MatchCompetitiveness AS (

    SELECT Season,
        ROUND(AVG(GoalDifference), 2) AS AverageGoalDifference,         -- Calculates the average goal difference for all games per season
        ROUND(AVG(OneGoalMatch) * 100, 2) AS OneGoalMatchPercentage,    -- Calculates the percent of games that were decided by one goal per season
        ROUND(AVG(Draw) * 100, 2) AS DrawPercentage                     -- Calculates the percent of games that ended as a draw per season
    FROM MatchResults
    GROUP BY Season
),

    -- Calculates total points for each team per season (same code as question 1), needed for league competitiveness table
SeasonStandings AS (

    SELECT Season, Team, SUM(Points) AS TotalPoints, SUM(GoalsFor) AS TotalGoalsScored,
        SUM(GoalsFor) - SUM(GoalsAgainst) AS GoalDifference
    FROM (

        SELECT Season,
            HomeTeam AS Team,
            CASE
                WHEN FTR = 'H' THEN 3
                WHEN FTR = 'D' THEN 1
                ELSE 0
            END AS Points,
            FTHG AS GoalsFor,
            FTAG AS GoalsAgainst
        FROM games

        UNION ALL

        SELECT Season,
            AwayTeam AS Team,
            CASE
                WHEN FTR = 'A' THEN 3
                WHEN FTR = 'D' THEN 1
                ELSE 0
            END AS Points,
            FTAG AS GoalsFor,
            FTHG AS GoalsAgainst
        FROM games
    )
    GROUP BY Season, Team
),

    -- Ranks team's based on points, goal difference, and goals scored, needed for league competitiveness table
RankedStandings AS (
    SELECT Season, Team, TotalPoints,
        ROW_NUMBER() OVER (
            PARTITION BY Season                                                     -- Ranks team's separately for each season
            ORDER BY TotalPoints DESC, GoalDifference DESC, TotalGoalsScored DESC   -- Ranks by points, if tied then goal difference, if tied again then total goals
        ) AS Position
    FROM SeasonStandings
),

    -- Calculates the points gaps between league positions
LeagueCompetitiveness AS (

    SELECT Season,
        MAX(CASE WHEN Position = 1 THEN TotalPoints END) - 
        MAX(CASE WHEN Position = 2 THEN TotalPoints END) AS FirstSecondGap,  -- Calculates the gap between first and second place in each season
        MAX(TotalPoints) - MIN(TotalPoints) AS FirstLastGap                  -- Calculates the gap between first and last place in each season
    FROM RankedStandings
    GROUP BY Season
)

    -- Combines all match competitiveness and league competitiveness tables
SELECT MatchCompetitiveness.Season,
    MatchCompetitiveness.AverageGoalDifference,
    MatchCompetitiveness.OneGoalMatchPercentage,
    MatchCompetitiveness.DrawPercentage,
    LeagueCompetitiveness.FirstSecondGap,
    LeagueCompetitiveness.FirstLastGap
FROM MatchCompetitiveness JOIN LeagueCompetitiveness 
    ON MatchCompetitiveness.Season = LeagueCompetitiveness.Season
ORDER BY MatchCompetitiveness.Season ASC;
