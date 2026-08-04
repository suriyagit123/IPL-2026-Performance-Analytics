-- ==========================================================
-- IPL 2026 ANALYSIS PROJECT
-- File: 01_schema.sql
-- Purpose: Creates the database and all tables with proper
--          keys and relationships (a real analyst's schema,
--          not one flat spreadsheet-style table).
-- ==========================================================

DROP DATABASE IF EXISTS ipl2026;
CREATE DATABASE ipl2026;
USE ipl2026;

-- ----------------------------------------------------------
-- 1. TEAMS
-- ----------------------------------------------------------
CREATE TABLE teams (
    team_id      INT AUTO_INCREMENT PRIMARY KEY,
    team_code    VARCHAR(5)  NOT NULL UNIQUE,      -- e.g. CSK, MI
    team_name    VARCHAR(50) NOT NULL,
    home_city    VARCHAR(50) NOT NULL,
    captain      VARCHAR(50),
    coach        VARCHAR(50),
    titles_won   INT DEFAULT 0
);

-- ----------------------------------------------------------
-- 2. VENUES
-- ----------------------------------------------------------
CREATE TABLE venues (
    venue_id     INT AUTO_INCREMENT PRIMARY KEY,
    venue_name   VARCHAR(100) NOT NULL,
    city         VARCHAR(50)  NOT NULL,
    capacity     INT
);

-- ----------------------------------------------------------
-- 3. PLAYERS
-- ----------------------------------------------------------
CREATE TABLE players (
    player_id    INT AUTO_INCREMENT PRIMARY KEY,
    player_name  VARCHAR(60) NOT NULL,
    team_id      INT NOT NULL,
    role         ENUM('Batter','Bowler','All-Rounder','Wicket-Keeper') NOT NULL,
    batting_style VARCHAR(20),   -- LHB / RHB
    bowling_style VARCHAR(30),   -- Rf, Ram, Lf, Legspin, etc.
    is_overseas  BOOLEAN DEFAULT FALSE,
    auction_price_cr DECIMAL(5,2),   -- price in INR crore
    FOREIGN KEY (team_id) REFERENCES teams(team_id)
);

-- ----------------------------------------------------------
-- 4. MATCHES
-- ----------------------------------------------------------
CREATE TABLE matches (
    match_id      INT AUTO_INCREMENT PRIMARY KEY,
    match_no      INT NOT NULL,
    match_date    DATE NOT NULL,
    venue_id      INT NOT NULL,
    team1_id      INT NOT NULL,
    team2_id      INT NOT NULL,
    toss_winner_id INT,
    toss_decision ENUM('Bat','Field'),
    winner_id     INT,
    win_margin    VARCHAR(30),      -- e.g. '6 runs' or '4 wickets'
    match_stage   ENUM('League','Eliminator','Qualifier1','Qualifier2','Final') DEFAULT 'League',
    player_of_match INT,
    FOREIGN KEY (venue_id) REFERENCES venues(venue_id),
    FOREIGN KEY (team1_id) REFERENCES teams(team_id),
    FOREIGN KEY (team2_id) REFERENCES teams(team_id),
    FOREIGN KEY (toss_winner_id) REFERENCES teams(team_id),
    FOREIGN KEY (winner_id) REFERENCES teams(team_id),
    FOREIGN KEY (player_of_match) REFERENCES players(player_id)
);

-- ----------------------------------------------------------
-- 5. BATTING SCORECARD (one row per player per match)
-- ----------------------------------------------------------
CREATE TABLE batting_scorecard (
    scorecard_id  INT AUTO_INCREMENT PRIMARY KEY,
    match_id      INT NOT NULL,
    player_id     INT NOT NULL,
    team_id       INT NOT NULL,
    runs_scored   INT DEFAULT 0,
    balls_faced   INT DEFAULT 0,
    fours         INT DEFAULT 0,
    sixes         INT DEFAULT 0,
    is_out        BOOLEAN DEFAULT TRUE,
    dismissal_type VARCHAR(30),
    batting_position INT,
    FOREIGN KEY (match_id) REFERENCES matches(match_id),
    FOREIGN KEY (player_id) REFERENCES players(player_id),
    FOREIGN KEY (team_id) REFERENCES teams(team_id)
);

-- ----------------------------------------------------------
-- 6. BOWLING SCORECARD (one row per player per match)
-- ----------------------------------------------------------
CREATE TABLE bowling_scorecard (
    scorecard_id  INT AUTO_INCREMENT PRIMARY KEY,
    match_id      INT NOT NULL,
    player_id     INT NOT NULL,
    team_id       INT NOT NULL,
    overs_bowled  DECIMAL(3,1) DEFAULT 0,
    runs_conceded INT DEFAULT 0,
    wickets_taken INT DEFAULT 0,
    maidens       INT DEFAULT 0,
    wides         INT DEFAULT 0,
    no_balls      INT DEFAULT 0,
    FOREIGN KEY (match_id) REFERENCES matches(match_id),
    FOREIGN KEY (player_id) REFERENCES players(player_id),
    FOREIGN KEY (team_id) REFERENCES teams(team_id)
);

-- ----------------------------------------------------------
-- 7. SEASON LEADERBOARD (aggregated official season stats —
--    handy for validating your own SUM/GROUP BY query results
--    against real published numbers)
-- ----------------------------------------------------------
CREATE TABLE season_batting_stats (
    player_id     INT PRIMARY KEY,
    innings       INT,
    total_runs    INT,
    average       DECIMAL(6,2),
    FOREIGN KEY (player_id) REFERENCES players(player_id)
);

CREATE TABLE season_bowling_stats (
    player_id     INT PRIMARY KEY,
    innings       INT,
    total_wickets INT,
    average       DECIMAL(6,2),
    FOREIGN KEY (player_id) REFERENCES players(player_id)
);
