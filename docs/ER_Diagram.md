                        IPL 2026 Performance Analytics Platform

                                     +----------------+
                                     |     TEAMS      |
                                     |----------------|
                                     | team_id (PK)   |
                                     | team_name      |
                                     | captain        |
                                     | coach          |
                                     +-------+--------+
                                             |
                                             |
                                   team_id (FK)
                                             |
                                             v

+----------------+                 +-------------------+               +----------------+
|    PLAYERS     |                 |      MATCHES      |               |     VENUES     |
|----------------|                 |-------------------|               |----------------|
| player_id (PK) |<--------------->| match_id (PK)     |<------------->| venue_id (PK)  |
| player_name    |                 | team1_id (FK)     |               | venue_name     |
| team_id (FK)   |                 | team2_id (FK)     |               | city           |
| role           |                 | venue_id (FK)     |               | country        |
| batting_style  |                 | match_date        |               +----------------+
| bowling_style  |                 | winner_team       |
+--------+-------+                 +---------+---------+
         |                                   |
         |                                   |
         |                                   |
         v                                   v

+--------------------------+      +---------------------------+
|    BATTING_SCORECARD     |      |    BOWLING_SCORECARD      |
|--------------------------|      |---------------------------|
| batting_id (PK)          |      | bowling_id (PK)           |
| match_id (FK)            |      | match_id (FK)             |
| player_id (FK)           |      | player_id (FK)            |
| runs                     |      | overs                     |
| balls                    |      | wickets                   |
| fours                    |      | runs_conceded             |
| sixes                    |      | economy                   |
| strike_rate              |      +---------------------------+
+-------------+------------+
              |
              |
              v

+----------------------------+
|     SEASON_STATISTICS      |
|----------------------------|
| season_id (PK)             |
| player_id (FK)             |
| total_runs                 |
| total_wickets              |
| batting_average            |
| strike_rate                |
| economy                    |
+----------------------------+
