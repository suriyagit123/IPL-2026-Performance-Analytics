-- ==========================================================
-- IPL 2026 ANALYSIS PROJECT
-- File: 05_analysis_queries.sql
-- Purpose: Real analyst-style questions, answered in SQL.
-- Organized in increasing difficulty:
--   A. Warm-up (single table)
--   B. Joins across tables
--   C. Aggregation & GROUP BY
--   D. Subqueries & window-style ranking
--   E. Business-style / "tell a story" questions
-- ==========================================================
USE ipl2026;

-- ==========================================================
-- SECTION A: WARM-UP
-- ==========================================================

-- A1. List all 10 teams with their captains and home cities.
SELECT team_name, captain, home_city
FROM teams;

-- A2. Which teams have never won an IPL title?
SELECT team_name, titles_won
FROM teams
WHERE titles_won = 0;

-- A3. List all overseas players and their auction price, most expensive first.
SELECT player_name, auction_price_cr
FROM players
WHERE is_overseas = TRUE
ORDER BY auction_price_cr DESC;

-- A4. How many players does each role (Batter/Bowler/All-Rounder/WK) have overall?
SELECT role, COUNT(*) AS player_count
FROM players
GROUP BY role;


-- ==========================================================
-- SECTION B: JOINS
-- ==========================================================

-- B1. Show each match with readable team names instead of IDs.
SELECT m.match_no, m.match_date,
       t1.team_name AS team1, t2.team_name AS team2,
       v.venue_name, v.city
FROM matches m
JOIN teams t1 ON m.team1_id = t1.team_id
JOIN teams t2 ON m.team2_id = t2.team_id
JOIN venues v ON m.venue_id = v.venue_id
ORDER BY m.match_date;

-- B2. Show the winner's name and margin for every match played so far.
SELECT m.match_no, w.team_name AS winner, m.win_margin, m.match_date
FROM matches m
JOIN teams w ON m.winner_id = w.team_id
ORDER BY m.match_date;

-- B3. List Player-of-the-Match winners with their team name.
SELECT m.match_no, p.player_name, t.team_name
FROM matches m
JOIN players p ON m.player_of_match = p.player_id
JOIN teams t ON p.team_id = t.team_id
ORDER BY m.match_no;

-- B4. Full batting scorecard (readable) for a specific match, e.g. match_no = 1.
SELECT p.player_name, t.team_name, b.runs_scored, b.balls_faced,
       b.fours, b.sixes,
       ROUND(b.runs_scored / NULLIF(b.balls_faced,0) * 100, 2) AS strike_rate
FROM batting_scorecard b
JOIN players p ON b.player_id = p.player_id
JOIN teams t ON b.team_id = t.team_id
WHERE b.match_id = 1
ORDER BY b.batting_position;


-- ==========================================================
-- SECTION C: AGGREGATION
-- ==========================================================

-- C1. Total runs scored and total wickets taken by each team across all sample matches.
SELECT t.team_name,
       SUM(b.runs_scored) AS total_runs
FROM batting_scorecard b
JOIN teams t ON b.team_id = t.team_id
GROUP BY t.team_name
ORDER BY total_runs DESC;

-- C2. Which team has conceded the most runs while bowling (i.e. weakest bowling unit so far)?
SELECT t.team_name, SUM(bw.runs_conceded) AS runs_given
FROM bowling_scorecard bw
JOIN teams t ON bw.team_id = t.team_id
GROUP BY t.team_name
ORDER BY runs_given DESC;

-- C3. Average strike rate per player across the sample matches (min 2 innings).
SELECT p.player_name,
       COUNT(*) AS innings_played,
       ROUND(AVG(b.runs_scored / NULLIF(b.balls_faced,0) * 100), 2) AS avg_strike_rate
FROM batting_scorecard b
JOIN players p ON b.player_id = p.player_id
GROUP BY p.player_name
HAVING COUNT(*) >= 2
ORDER BY avg_strike_rate DESC;

-- C4. Toss decision trend: how often do teams choose to Bat vs Field after winning the toss?
SELECT toss_decision, COUNT(*) AS times_chosen
FROM matches
GROUP BY toss_decision;

-- C5. Does winning the toss actually help win the match? (toss winner == match winner)
SELECT
    SUM(CASE WHEN toss_winner_id = winner_id THEN 1 ELSE 0 END) AS toss_winner_also_match_winner,
    SUM(CASE WHEN toss_winner_id <> winner_id THEN 1 ELSE 0 END) AS toss_winner_lost,
    COUNT(*) AS total_matches
FROM matches;

-- C6. Venue-wise match count (which venues are hosting the most games?)
SELECT v.venue_name, v.city, COUNT(*) AS matches_hosted
FROM matches m
JOIN venues v ON m.venue_id = v.venue_id
GROUP BY v.venue_name, v.city
ORDER BY matches_hosted DESC;


-- ==========================================================
-- SECTION D: SUBQUERIES & RANKING
-- ==========================================================

-- D1. Orange Cap race — Top 5 run-scorers of the season.
SELECT p.player_name, t.team_name, s.total_runs, s.innings, s.average
FROM season_batting_stats s
JOIN players p ON s.player_id = p.player_id
JOIN teams t ON p.team_id = t.team_id
ORDER BY s.total_runs DESC
LIMIT 5;

-- D2. Purple Cap race — Top 5 wicket-takers of the season.
SELECT p.player_name, t.team_name, s.total_wickets, s.innings, s.average
FROM season_bowling_stats s
JOIN players p ON s.player_id = p.player_id
JOIN teams t ON p.team_id = t.team_id
ORDER BY s.total_wickets DESC
LIMIT 5;

-- D3. Rank every player's season run tally within their own team (who's the top run-getter per team?)
SELECT t.team_name, p.player_name, s.total_runs,
       RANK() OVER (PARTITION BY t.team_id ORDER BY s.total_runs DESC) AS team_rank
FROM season_batting_stats s
JOIN players p ON s.player_id = p.player_id
JOIN teams t ON p.team_id = t.team_id
ORDER BY t.team_name, team_rank;

-- D4. Find players who scored a half-century (50+) in any sample match.
SELECT p.player_name, m.match_no, b.runs_scored
FROM batting_scorecard b
JOIN players p ON b.player_id = p.player_id
JOIN matches m ON b.match_id = m.match_id
WHERE b.runs_scored >= 50
ORDER BY b.runs_scored DESC;

-- D5. Find bowlers with a 3-wicket haul or better in any single sample match.
SELECT p.player_name, m.match_no, bw.wickets_taken, bw.overs_bowled, bw.runs_conceded
FROM bowling_scorecard bw
JOIN players p ON bw.player_id = p.player_id
JOIN matches m ON bw.match_id = m.match_id
WHERE bw.wickets_taken >= 3
ORDER BY bw.wickets_taken DESC;

-- D6. Players who are in the top run-scorers list AND have never played overseas
--     (find domestic breakout stars) using a subquery.
SELECT p.player_name, s.total_runs
FROM season_batting_stats s
JOIN players p ON s.player_id = p.player_id
WHERE p.is_overseas = FALSE
  AND s.total_runs > (SELECT AVG(total_runs) FROM season_batting_stats)
ORDER BY s.total_runs DESC;


-- ==========================================================
-- SECTION E: BUSINESS-STYLE / STORY QUESTIONS
-- ==========================================================

-- E1. Build a mini POINTS TABLE from the sample matches
--     (2 points per win — standard IPL scoring, no NRR here).
SELECT t.team_name,
       COUNT(m.match_id) AS matches_played,
       SUM(CASE WHEN m.winner_id = t.team_id THEN 1 ELSE 0 END) AS wins,
       SUM(CASE WHEN m.winner_id <> t.team_id THEN 1 ELSE 0 END) AS losses,
       SUM(CASE WHEN m.winner_id = t.team_id THEN 2 ELSE 0 END) AS points
FROM teams t
LEFT JOIN matches m ON t.team_id IN (m.team1_id, m.team2_id)
GROUP BY t.team_name
ORDER BY points DESC, wins DESC;

-- E2. Most valuable auction buys: overseas players under 10 Cr who are
--     also top-5 in the season run/wicket charts (bargain signings).
SELECT p.player_name, p.auction_price_cr, s.total_runs
FROM players p
JOIN season_batting_stats s ON p.player_id = s.player_id
WHERE p.is_overseas = TRUE AND p.auction_price_cr < 10
ORDER BY s.total_runs DESC
LIMIT 5;

-- E3. Team-wise batting depth: average runs per batting position (1 to 6)
--     to see which teams rely on top order vs finishers.
SELECT t.team_name, b.batting_position, ROUND(AVG(b.runs_scored),1) AS avg_runs
FROM batting_scorecard b
JOIN teams t ON b.team_id = t.team_id
GROUP BY t.team_name, b.batting_position
ORDER BY t.team_name, b.batting_position;

-- E4. "Death bowling specialists": bowlers with the best economy rate
--     (runs conceded per over) across sample matches, min 3 overs bowled.
SELECT p.player_name,
       ROUND(SUM(bw.runs_conceded) / SUM(bw.overs_bowled), 2) AS economy_rate,
       SUM(bw.wickets_taken) AS total_wickets
FROM bowling_scorecard bw
JOIN players p ON bw.player_id = p.player_id
GROUP BY p.player_name
HAVING SUM(bw.overs_bowled) >= 3
ORDER BY economy_rate ASC
LIMIT 10;

-- E5. Head-to-head: how have CSK and MI historically matched up in this
--     sample dataset? (classic IPL rivalry query)
SELECT
    (SELECT team_name FROM teams WHERE team_code='CSK') AS team_a,
    (SELECT team_name FROM teams WHERE team_code='MI') AS team_b,
    COUNT(*) AS matches_played,
    SUM(CASE WHEN winner_id = (SELECT team_id FROM teams WHERE team_code='CSK') THEN 1 ELSE 0 END) AS csk_wins,
    SUM(CASE WHEN winner_id = (SELECT team_id FROM teams WHERE team_code='MI') THEN 1 ELSE 0 END) AS mi_wins
FROM matches
WHERE (team1_id = (SELECT team_id FROM teams WHERE team_code='CSK') AND team2_id = (SELECT team_id FROM teams WHERE team_code='MI'))
   OR (team1_id = (SELECT team_id FROM teams WHERE team_code='MI') AND team2_id = (SELECT team_id FROM teams WHERE team_code='CSK'));

-- E6. Which uncapped/young domestic players (auction price < 2 Cr) are punching
--     above their weight this season? (Vaibhav Suryavanshi storyline)
SELECT p.player_name, p.auction_price_cr, s.total_runs, s.average
FROM players p
JOIN season_batting_stats s ON p.player_id = s.player_id
WHERE p.auction_price_cr < 2
ORDER BY s.total_runs DESC;

-- E7. Create a simple "Team Value Report": total auction spend vs total
--     season runs produced, to see which franchise is getting the best ROI.
SELECT t.team_name,
       SUM(p.auction_price_cr) AS total_spend_cr,
       SUM(s.total_runs) AS runs_produced,
       ROUND(SUM(s.total_runs) / SUM(p.auction_price_cr), 1) AS runs_per_crore
FROM players p
JOIN teams t ON p.team_id = t.team_id
JOIN season_batting_stats s ON p.player_id = s.player_id
GROUP BY t.team_name
ORDER BY runs_per_crore DESC;

-- ==========================================================
-- END OF ANALYSIS FILE
-- Try adding your own questions here as you explore the data,
-- e.g. "Which venue has the highest average first-innings score?"
-- or "Does batting first or chasing win more often at each venue?"
-- ==========================================================
