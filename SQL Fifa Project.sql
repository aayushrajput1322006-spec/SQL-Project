select * from team_data;
select * from group_stats;
select * from data_matadescription;
#WRITE a sql query to show all the UNIQUE team names

select distinct team from team_data;

#Write a SQL query to show name of team which has rank 1 from group 7

select team,`group` ,`rank`  from group_stats where `group` = 7 and `rank` = 1;

# WRITE a sql query to show count of all team

select COUNT(*) from team_data;


# Write  a SQL query to show matches_played by each team

select distinct team ,matches_played from group_stats;

# Write a SQL query to show team, percent of wins with respect to matches_played by each 
#team and name the resulting column as wins_percent
select team,round((wins * 100.0 /matches_played),2) as wins_percent from group_stats;

# Write a SQL query to show which team has maximum goals_scored and how much
select * from group_stats;
select team,goals_scored as goals from group_stats where goals_scored = (select max(goals_scored)
from group_stats);
# Write a SQL query to show percent of draws with respect to matches_played round of to 2 digits by each team
select team,ROUND((draws * 100/nullif (matches_played,0)),2) as draws from group_stats;
# Write a SQL query to show which team has maximum goals_scored and how much
select * from team_data;
select * from group_stats;
select * from data_matadescription;
select team,goals as Max_goals from team_data
order by Max_goals desc
limit 1;
# Write a SQL query to show percent of losses with respect to matches_played by each team in ascending 
#order by losses and name the resulting column as losses_percent
select team,round((losses * 100/nullif(matches_played,0)),2) as losses_percent from group_stats 
order by losses_percent;

# Write a SQL query to show the average goal_difference
select ROUND(avg(goal_difference),2) from group_stats; 
# Write a SQL query to show name of the team where points are 0
select team,points from group_stats where points = 0;
# Write a SQL query to show all data where expected_goal_scored is less than exp_goal_conceded
select team,expected_goal_scored,exp_goal_conceded from group_stats
where expected_goal_scored < exp_goal_conceded
order by expected_goal_scored < exp_goal_conceded;
# Write a SQL query to show data where exp_goal_difference is in between -0.5 and 0.5
select team,exp_goal_difference from group_stats where exp_goal_difference between -0.5 and 0.5
order by exp_goal_difference desc;
# Write a SQL query to show all data in ascending order by exp_goal_difference_per_90 
select team,exp_goal_difference_per_90 from group_stats where exp_goal_difference
order by exp_goal_difference asc;
# Write a SQL query to show team which has maximum number of players_used
select team,players_used from team_data where (select max(players_used) from team_data);
# Write a SQL query to show each team name and avg_age in ascending order by avg_age
select team,avg_age from team_data 
order by avg_age asc;
# WRITE a sql queryto show average possession of teams
select team,possession from team_data where (select avg(possession) from team_data);
# Write a SQL query to show team which has played atleast 5 games
select team,matches_played from group_stats where matches_played >= 5;
# Write a SQL query to show all data for which minutes is greater than 600
select team,minutes from team_data where minutes > 600;
# Write a SQL query to show team, goals, assists in ascending order by goals
select team,goals,assists from team_data
order by goals asc;
# Write a SQL query to show team, pens_made, pens_att in descending order by pens_made
select team,pens_made,pens_att from team_data
order by pens_made desc;
# Write a SQL query to show team, cards_yellow, cards_red where
# cards_red is equal to 1 in ascending order by cards_yellow
select team,cards_yellow,cards_red from team_data 
where cards_red = 1 
order by cards_yellow asc;
# Write a SQL query to show team, goals_per90, assists_per90, goals_assists_per90
# in descending order by goals_assists_per90
select team,goals_per90,assists_per90,goals_assists_per90 from team_data
order by goals_assists_per90 desc;
# Write a SQL query to show team, goals_per90, assists_per90, goals_assists_per90
# in ascending order by goals_assists_per90
select team,goals_per90,assists_per90,goals_assists_per90 from team_data
order by goals_assists_per90 asc;
# Write a SQL query to show team, shots, shots_on_target,
# shots_on_target_pct where shots_on_target_pct is less than 30 in ascending order by shots_on_target_pct
select team,shots,shots_on_target,shots_on_target_pct from team_data where shots_on_target_pct < 30
order by  shots_on_target_pct asc;

# Write a SQL query to show team, shots_per90, shots_on_target_per90 for team Belgium
select * from team_data;
select * from group_stats;
select * from data_matadescription;
select team,shots_per90,shots_on_target_per90 from team_data where team ="Belgium";
 # Write a SQL query to show team, goals_per_shot, goals_per_shot_on_target,
# average_shot_distance in descending order by average_shot_distance
select team,goals_per_shot,goals_per_shot_on_target,average_shot_distance from team_data 
order by average_shot_distance desc;
# Write a SQL query to show team, errors, touches for which errors is 0 and touches is less than 1500
select team,errors,touches from team_data where errors = 0 and touches < 1500;
# Write a SQL query to show team, fouls which has maximum number of fouls
select team,fouls from team_data where fouls =(select max(fouls) from team_data);
# Write a SQL query to show team, offisdes which has offsides less than 10 or greater than 20
select team,offsides from team_data where offsides < 10 or offsides > 20;
# Write a SQL query to show team, aerials_won, aerials_lost,
# aerials_won_pct in descendig order by aerials_won_pct
select team,aerials_won,aerials_lost,aerials_won_pct from team_data 
order by aerials_won_pct desc;
# WRITE a sql query to show number of teams each group has
select team,`group` from group_stats gs ;
# Write a SQL query to show team names group 6 has
select team,`group` from group_stats where `group` = 6;
#Write a SQL query to show Australia belongs to which group
select team,`group` from group_stats where team = 'Australia';
# Write a SQL query to show group, average wins by each group
select `group`,AVG(wins) from group_stats
group by `group`;
# Write a SQL query to show group, 
#maximum expected_goal_scored by each group in ascending order by expected_goal_score
select * from team_data;
select * from group_stats;
select * from data_matadescription; 
select `group`, MAX(expected_goal_scored ) from group_stats
group by `group` 
order by MAX(expected_goal_scored )asc;
# 37 Write a SQL query to show group, minimum exp_goal_conceded by each group 
# in descending order by exp_goal_conceded
select `group`,MIN(exp_goal_conceded) from group_stats
group by `group` 
order by MIN(exp_goal_conceded) desc;
# 38 Write a SQL query to show group, 
# average exp_goal_difference_per_90 for each group in ascending order by exp_goal_difference_per_90
select `group`, avg(exp_goal_difference_per_90 ) from group_stats
group by `group` 
order by avg(exp_goal_difference_per_90 )asc;
# 39 WRITE a query to show which team has equal number of goals_scored and goals_against
select team,goals_scored,goals_against from group_stats where goals_scored= goals_against; 
# 40 WRITE a query to show which team has maximum players_used
select team,players_used  from team_data
where players_used  = (select MAX(players_used ) from team_data);
# 41 WRITE a query to show team, players_used, 
# avg_age, games, minutes  where minutes less than 500 and greater than 200
 select team,players_used ,avg_age ,games ,minutes  from team_data 
 where minutes  < 500 and minutes > 200;
 # 42 WRITE a query to show all data of group_stats in ascending order BY points
 select * from group_stats order by points asc;
 # 43 WRITE a query to show ALL UNIQUE team in ascending order by team
 select distinct team from group_stats order by team asc;
 # 44 WRITE a query to show average avg_age of each group and arrange it in descending order by avg_age.
 select * from team_data;
select * from group_stats;
select * from data_matadescription;
select AVG(avg_age),`group` from team_data
inner join group_stats on team_data.team = group_stats.team 
group by `group` 
order by AVG(team_data.avg_age) desc;
# 45 WRITE a query to show sum of fouls for each group and arrange it in ascending order by fouls.
select s.`group` , SUM(t.fouls) AS total_fouls from team_data t
join group_stats s on t.team = s.team
group by s.`group` 
order by total_fouls asc;
# 46 WRITE a query to show total number of games for each group and arrange it in descending order by games.
select count(games) as Total_games,`group` from team_data inner join group_stats 
on team_data.team=group_stats.team 
group by `group` 
order by count(games) desc;
# 47 WRITE a query to show total number of players_used for each group and arrange it in ascending order by players_used.
select * from team_data;
select * from group_stats;
select * from data_matadescription;
select s.`group` , SUM(t.players_used ) AS total_player_used from team_data t
join group_stats s on t.team = s.team
group by s.`group` 
order by total_player_used asc;
# 48 WRITE a query to show total number of offsides for each group and arrange it in ascending order by offsides.
select s.`group` , SUM(t.offsides) AS total_offsides from team_data t
join group_stats s on t.team = s.team
group by s.`group` 
order by total_offsides
# 49 WRITE a query to show average passes_pct for each group and arrange it in descending order by passes_pct.

select s.`group` , SUM(t.passes_pct) AS total_passes from team_data t
join group_stats s on t.team = s.team
group by s.`group` 
order by total_passes desc;

# 50 WRITE a query to show average goals_per90 for each group and arrange it in ascending order by goals_per90.
select s.`group` , SUM(t.goals_assists_per90 ) AS total_goals_per90 from team_data t
join group_stats s on t.team = s.team
group by s.`group` 
order by total_goals_per90 asc;












