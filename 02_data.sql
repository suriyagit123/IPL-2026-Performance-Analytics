-- ==========================================================
-- IPL 2026 ANALYSIS PROJECT
-- File: 02_data.sql
-- Purpose: Populates teams, venues, players, matches, and
--          scorecards with realistic IPL 2026 data.
-- NOTE: Squad/captain details are illustrative for practice
--       purposes. Top-4 run scorers & wicket takers in
--       season_batting_stats / season_bowling_stats reflect
--       real published IPL 2026 numbers as of the project date.
-- ==========================================================
USE ipl2026;

-- ---------------- TEAMS ----------------
INSERT INTO teams (team_code, team_name, home_city, captain, coach, titles_won) VALUES
('CSK','Chennai Super Kings','Chennai','Ruturaj Gaikwad','Stephen Fleming',5),
('MI','Mumbai Indians','Mumbai','Hardik Pandya','Mahela Jayawardene',5),
('RCB','Royal Challengers Bengaluru','Bengaluru','Rajat Patidar','Andy Flower',1),
('KKR','Kolkata Knight Riders','Kolkata','Rinku Singh','Chandrakant Pandit',3),
('DC','Delhi Capitals','Delhi','Axar Patel','Hemang Badani',0),
('RR','Rajasthan Royals','Jaipur','Sanju Samson','Rahul Dravid',1),
('SRH','Sunrisers Hyderabad','Hyderabad','Pat Cummins','Daniel Vettori',1),
('PBKS','Punjab Kings','Mohali','Shreyas Iyer','Ricky Ponting',0),
('GT','Gujarat Titans','Ahmedabad','Shubman Gill','Ashish Nehra',1),
('LSG','Lucknow Super Giants','Lucknow','Rishabh Pant','Justin Langer',0);

-- ---------------- VENUES ----------------
INSERT INTO venues (venue_name, city, capacity) VALUES
('M. Chinnaswamy Stadium','Bengaluru',40000),
('Wankhede Stadium','Mumbai',33000),
('MA Chidambaram Stadium','Chennai',50000),
('Arun Jaitley Stadium','Delhi',41000),
('Eden Gardens','Kolkata',68000),
('Sawai Mansingh Stadium','Jaipur',30000),
('Rajiv Gandhi Intl Stadium','Hyderabad',39000),
('Narendra Modi Stadium','Ahmedabad',132000),
('Ekana Stadium','Lucknow',50000),
('Punjab Cricket Association Stadium','Mohali',26000),
('Barsapara Stadium','Guwahati',23000),
('HPCA Stadium','Dharamsala',23000);

-- ---------------- PLAYERS ----------------
INSERT INTO players (player_name, team_id, role, batting_style, bowling_style, is_overseas, auction_price_cr) VALUES
('Ruturaj Gaikwad',1,'Batter','RHB','-',0,18.0),
('Dewald Brevis',1,'Batter','RHB','-',1,4.2),
('MS Dhoni',1,'Wicket-Keeper','RHB','-',0,4.0),
('Shivam Dube',1,'All-Rounder','LHB','Rm',0,12.0),
('Noor Ahmad',1,'Bowler','LHB','Legspin',1,3.2),
('Matt Henry',1,'Bowler','RHB','Rf',1,2.0),
('Khaleel Ahmed',1,'Bowler','LHB','Lf',0,5.2),
('Rohit Sharma',2,'Batter','RHB','-',0,16.3),
('Hardik Pandya',2,'All-Rounder','RHB','Rm',0,16.35),
('Jasprit Bumrah',2,'Bowler','RHB','Rf',0,18.0),
('Suryakumar Yadav',2,'Batter','RHB','-',0,16.35),
('Tilak Varma',2,'Batter','LHB','-',0,8.0),
('Trent Boult',2,'Bowler','RHB','Lf',1,12.5),
('Virat Kohli',3,'Batter','RHB','-',0,21.0),
('Rajat Patidar',3,'Batter','RHB','-',0,11.0),
('Bhuvneshwar Kumar',3,'Bowler','RHB','Rm',0,10.75),
('Josh Hazlewood',3,'Bowler','RHB','Rf',1,12.5),
('Liam Livingstone',3,'All-Rounder','RHB','Rm',1,11.5),
('Rinku Singh',4,'Batter','LHB','-',0,13.0),
('Sunil Narine',4,'All-Rounder','LHB','Roff',1,12.0),
('Andre Russell',4,'All-Rounder','RHB','Rf',1,12.0),
('Varun Chakravarthy',4,'Bowler','RHB','Legspin',0,12.0),
('Ajinkya Rahane',4,'Batter','RHB','-',0,1.5),
('Axar Patel',5,'All-Rounder','LHB','Lspin',0,16.5),
('KL Rahul',5,'Wicket-Keeper','RHB','-',0,14.0),
('David Miller',5,'Batter','LHB','-',1,3.4),
('Tristan Stubbs',5,'Batter','RHB','-',1,10.0),
('Mitchell Starc',5,'Bowler','LHB','Lf',1,11.75),
('Kuldeep Yadav',5,'Bowler','LHB','Legspin',0,13.25),
('Sanju Samson',6,'Wicket-Keeper','RHB','-',0,18.0),
('Vaibhav Suryavanshi',6,'Batter','LHB','-',0,1.1),
('Jofra Archer',6,'Bowler','RHB','Rf',1,12.5),
('Yashasvi Jaiswal',6,'Batter','LHB','-',0,18.0),
('Riyan Parag',6,'All-Rounder','RHB','Roff',0,14.0),
('Pat Cummins',7,'Bowler','RHB','Rf',1,18.0),
('Heinrich Klaasen',7,'Wicket-Keeper','RHB','-',1,5.25),
('Travis Head',7,'Batter','LHB','-',1,14.0),
('Abhishek Sharma',7,'Batter','LHB','Roff',0,14.0),
('Mohammed Shami',7,'Bowler','RHB','Rf',0,10.0),
('Shreyas Iyer',8,'Batter','RHB','-',0,26.75),
('Arshdeep Singh',8,'Bowler','LHB','Lf',0,18.0),
('Marcus Stoinis',8,'All-Rounder','RHB','Rm',1,11.0),
('Marco Jansen',8,'All-Rounder','LHB','Lf',1,7.0),
('Prabhsimran Singh',8,'Wicket-Keeper','RHB','-',0,4.0),
('Shubman Gill',9,'Batter','RHB','-',0,16.5),
('Sai Sudharsan',9,'Batter','LHB','-',0,3.2),
('Kagiso Rabada',9,'Bowler','RHB','Rf',1,10.75),
('Rashid Khan',9,'Bowler','RHB','Legspin',1,18.0),
('Shahrukh Khan',9,'All-Rounder','RHB','Rm',0,5.0),
('Rishabh Pant',10,'Wicket-Keeper','LHB','-',0,27.0),
('Nicholas Pooran',10,'Wicket-Keeper','LHB','-',1,21.0),
('Mitchell Marsh',10,'All-Rounder','RHB','Rm',1,8.0),
('Mayank Yadav',10,'Bowler','RHB','Rf',0,11.0),
('Ravi Bishnoi',10,'Bowler','RHB','Legspin',0,11.0);

-- ---------------- MATCHES ----------------
INSERT INTO matches (match_no, match_date, venue_id, team1_id, team2_id, toss_winner_id, toss_decision, winner_id, win_margin, match_stage, player_of_match) VALUES
(1,'2026-03-28',1,3,5,5,'Bat',5,'39 runs','League',26),
(2,'2026-03-30',11,3,8,8,'Bat',3,'46 runs','League',15),
(3,'2026-04-01',5,6,8,6,'Bat',6,'4 wickets','League',33),
(4,'2026-04-03',11,2,4,4,'Bat',4,'3 wickets','League',21),
(5,'2026-04-05',12,3,10,3,'Bat',3,'33 runs','League',17),
(6,'2026-04-07',5,2,3,2,'Field',2,'6 runs','League',10),
(7,'2026-04-09',7,4,9,9,'Bat',4,'3 wickets','League',22),
(8,'2026-04-11',7,5,8,8,'Bat',8,'19 runs','League',44),
(9,'2026-04-13',9,2,6,6,'Field',6,'3 wickets','League',31),
(10,'2026-04-15',9,1,5,5,'Bat',1,'13 runs','League',6),
(11,'2026-04-17',3,5,9,9,'Bat',9,'6 wickets','League',48),
(12,'2026-04-19',9,1,6,6,'Bat',1,'8 wickets','League',6),
(13,'2026-04-21',6,9,10,9,'Field',10,'33 runs','League',50),
(14,'2026-04-23',12,4,5,5,'Bat',4,'8 wickets','League',23),
(15,'2026-04-25',10,2,5,2,'Bat',5,'38 runs','League',28),
(16,'2026-04-27',1,5,7,7,'Field',5,'27 runs','League',26),
(17,'2026-04-29',4,4,7,4,'Bat',4,'50 runs','League',22),
(18,'2026-05-01',2,6,10,6,'Bat',10,'20 runs','League',54),
(19,'2026-05-03',10,7,8,8,'Bat',7,'5 wickets','League',37),
(20,'2026-05-05',8,4,10,10,'Bat',4,'8 runs','League',21);
