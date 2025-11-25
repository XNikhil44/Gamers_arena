<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Matches - Gamers Arena</title>
<style>
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
}

@keyframes gradientShift {
  0% { background-position: 0% 50%; }
  50% { background-position: 100% 50%; }
  100% { background-position: 0% 50%; }
}

body {
  font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
  background: linear-gradient(-45deg, #0a0e27, #1a1a2e, #16213e, #0f3460);
  background-size: 400% 400%;
  animation: gradientShift 15s ease infinite;
  min-height: 100vh;
}

.container {
  display: flex;
  min-height: 100vh;
}

.sidebar {
  width: 260px;
  background: rgba(20, 20, 40, 0.95);
  padding: 30px 0;
  box-shadow: 2px 0 20px rgba(0, 255, 136, 0.2);
  position: fixed;
  height: 100vh;
  overflow-y: auto;
  border-right: 2px solid rgba(0, 255, 136, 0.3);
}

.sidebar h2 {
  color: #00ff88;
  text-align: center;
  margin-bottom: 10px;
  font-size: 24px;
  font-weight: 800;
  text-transform: uppercase;
  letter-spacing: 3px;
  text-shadow: 0 0 20px rgba(0, 255, 136, 0.5);
}

.sidebar .subtitle {
  text-align: center;
  color: #ff00ff;
  font-size: 12px;
  margin-bottom: 30px;
  font-weight: 600;
  text-transform: uppercase;
  letter-spacing: 2px;
}

.nav {
  list-style: none;
}

.nav a {
  display: flex;
  align-items: center;
  gap: 12px;
  padding: 14px 30px;
  color: rgba(255, 255, 255, 0.7);
  text-decoration: none;
  transition: all 0.3s ease;
  border-left: 4px solid transparent;
  font-weight: 600;
  text-transform: uppercase;
  letter-spacing: 1px;
}

.nav a:hover,
.nav a.active {
  background: linear-gradient(90deg, rgba(0, 255, 136, 0.2) 0%, transparent 100%);
  color: #00ff88;
  border-left-color: #00ff88;
  text-shadow: 0 0 10px rgba(0, 255, 136, 0.5);
}

.main-content {
  flex: 1;
  margin-left: 260px;
  padding: 30px;
}

.page-title {
  background: rgba(20, 20, 40, 0.95);
  padding: 25px 30px;
  border-radius: 15px;
  margin-bottom: 30px;
  box-shadow: 0 0 30px rgba(0, 255, 136, 0.3);
  border: 2px solid rgba(0, 255, 136, 0.3);
}

.page-title h1 {
  color: #00ff88;
  font-size: 32px;
  font-weight: 800;
  text-transform: uppercase;
  letter-spacing: 3px;
  text-shadow: 0 0 20px rgba(0, 255, 136, 0.6);
}

.page-title p {
  color: rgba(255, 255, 255, 0.8);
  margin-top: 10px;
  font-weight: 600;
  text-transform: uppercase;
  letter-spacing: 1px;
}

.team-stats {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(150px, 1fr));
  gap: 20px;
  margin-bottom: 30px;
}

.stat-box {
  background: rgba(20, 20, 40, 0.95);
  padding: 20px;
  border-radius: 15px;
  box-shadow: 0 0 30px rgba(0, 255, 136, 0.2);
  text-align: center;
  border: 2px solid rgba(0, 255, 136, 0.3);
}

.stat-value {
  font-size: 32px;
  font-weight: 700;
  color: #ffffff;
  margin: 10px 0;
  text-shadow: 0 0 15px rgba(255, 255, 255, 0.3);
}

.stat-label {
  color: #ff00ff;
  font-size: 12px;
  font-weight: 700;
  text-transform: uppercase;
  letter-spacing: 1px;
}

.matches-section {
  margin-bottom: 30px;
}

.section-header {
  background: rgba(20, 20, 40, 0.95);
  padding: 15px 25px;
  border-radius: 10px;
  margin-bottom: 15px;
  box-shadow: 0 0 30px rgba(0, 255, 136, 0.2);
  border: 2px solid rgba(0, 255, 136, 0.3);
}

.section-header h2 {
  color: #00ff88;
  font-size: 20px;
  font-weight: 800;
  text-transform: uppercase;
  letter-spacing: 2px;
  text-shadow: 0 0 15px rgba(0, 255, 136, 0.5);
}

.match-card {
  background: rgba(20, 20, 40, 0.95);
  padding: 30px;
  border-radius: 15px;
  margin-bottom: 15px;
  box-shadow: 0 0 30px rgba(0, 255, 136, 0.2);
  transition: all 0.3s ease;
  border: 2px solid rgba(0, 255, 136, 0.3);
}

.match-card:hover {
  transform: translateY(-5px);
  box-shadow: 0 0 40px rgba(0, 255, 136, 0.4);
}

.match-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 20px;
  padding-bottom: 15px;
  border-bottom: 2px solid rgba(0, 255, 136, 0.3);
}

.match-competition {
  display: inline-block;
  padding: 6px 15px;
  background: linear-gradient(135deg, #00ff88, #00cc6a);
  color: #0a0e27;
  border-radius: 20px;
  font-size: 12px;
  font-weight: 700;
  text-transform: uppercase;
  letter-spacing: 1px;
  box-shadow: 0 0 15px rgba(0, 255, 136, 0.4);
}

.match-date {
  color: rgba(255, 255, 255, 0.7);
  font-size: 13px;
  font-weight: 600;
  text-transform: uppercase;
  letter-spacing: 1px;
}

.match-teams {
  display: grid;
  grid-template-columns: 1fr auto 1fr;
  gap: 30px;
  align-items: center;
  margin-bottom: 20px;
}

.team {
  text-align: center;
}

.team-logo {
  width: 80px;
  height: 80px;
  border-radius: 50%;
  background: linear-gradient(135deg, #00ff88, #00cc6a);
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 40px;
  margin: 0 auto 15px;
  box-shadow: 0 0 30px rgba(0, 255, 136, 0.5);
  font-weight: 800;
  color: #0a0e27;
}

.team-name {
  font-size: 18px;
  font-weight: 700;
  color: #00ff88;
  text-transform: uppercase;
  letter-spacing: 1px;
}

.match-score {
  text-align: center;
}

.score {
  font-size: 48px;
  font-weight: 800;
  color: #ffffff;
  display: flex;
  gap: 15px;
  align-items: center;
  text-shadow: 0 0 20px rgba(255, 255, 255, 0.3);
}

.vs {
  font-size: 18px;
  color: #ff00ff;
  font-weight: 700;
  text-transform: uppercase;
  letter-spacing: 2px;
}

.match-result {
  text-align: center;
  padding: 10px;
  border-radius: 8px;
  font-weight: 700;
  margin-top: 10px;
  text-transform: uppercase;
  letter-spacing: 2px;
}

.result-won {
  background: rgba(0, 255, 136, 0.2);
  color: #00ff88;
  border: 1px solid rgba(0, 255, 136, 0.4);
  box-shadow: 0 0 20px rgba(0, 255, 136, 0.3);
}

.result-lost {
  background: rgba(255, 0, 100, 0.2);
  color: #ff0064;
  border: 1px solid rgba(255, 0, 100, 0.4);
  box-shadow: 0 0 20px rgba(255, 0, 100, 0.3);
}

.result-draw {
  background: rgba(255, 0, 255, 0.2);
  color: #ff00ff;
  border: 1px solid rgba(255, 0, 255, 0.4);
  box-shadow: 0 0 20px rgba(255, 0, 255, 0.3);
}

.result-upcoming {
  background: rgba(0, 200, 255, 0.2);
  color: #00c8ff;
  border: 1px solid rgba(0, 200, 255, 0.4);
  box-shadow: 0 0 20px rgba(0, 200, 255, 0.3);
}

.match-details {
  display: flex;
  justify-content: space-around;
  padding: 20px;
  background: rgba(0, 255, 136, 0.05);
  border-radius: 10px;
  margin-top: 20px;
  border: 1px solid rgba(0, 255, 136, 0.2);
}

.detail-item {
  text-align: center;
}

.detail-label {
  color: rgba(255, 255, 255, 0.6);
  font-size: 12px;
  margin-bottom: 5px;
  font-weight: 600;
  text-transform: uppercase;
  letter-spacing: 1px;
}

.detail-value {
  color: #ff00ff;
  font-weight: 700;
  font-size: 16px;
  text-shadow: 0 0 10px rgba(255, 0, 255, 0.5);
}

.player-performance {
  margin-top: 20px;
  padding: 15px;
  background: rgba(255, 0, 255, 0.1);
  border-radius: 8px;
  border-left: 4px solid #ff00ff;
  border: 1px solid rgba(255, 0, 255, 0.3);
}

.player-performance h4 {
  color: #ff00ff;
  margin-bottom: 10px;
  font-size: 15px;
  font-weight: 800;
  text-transform: uppercase;
  letter-spacing: 1px;
  text-shadow: 0 0 10px rgba(255, 0, 255, 0.5);
}

.player-stats {
  display: flex;
  gap: 20px;
  flex-wrap: wrap;
  font-size: 13px;
  color: rgba(255, 255, 255, 0.8);
  font-weight: 600;
  text-transform: uppercase;
  letter-spacing: 1px;
}

.standings {
  background: rgba(20, 20, 40, 0.95);
  padding: 25px;
  border-radius: 15px;
  box-shadow: 0 0 30px rgba(0, 255, 136, 0.2);
  border: 2px solid rgba(0, 255, 136, 0.3);
}

.standings h3 {
  color: #00ff88;
  margin-bottom: 20px;
  font-size: 20px;
  font-weight: 800;
  text-transform: uppercase;
  letter-spacing: 2px;
  text-shadow: 0 0 15px rgba(0, 255, 136, 0.5);
}

.standings-table {
  width: 100%;
  border-collapse: collapse;
}

.standings-table th {
  background: rgba(0, 255, 136, 0.1);
  padding: 12px;
  text-align: left;
  font-size: 12px;
  color: #00ff88;
  font-weight: 700;
  text-transform: uppercase;
  letter-spacing: 1px;
  border: 1px solid rgba(0, 255, 136, 0.2);
}

.standings-table td {
  padding: 12px;
  border-bottom: 1px solid rgba(0, 255, 136, 0.2);
  font-size: 14px;
  color: rgba(255, 255, 255, 0.8);
  font-weight: 600;
}

.standings-table tr:hover {
  background: rgba(0, 255, 136, 0.05);
}

.position {
  font-weight: 700;
  color: #ff00ff;
  width: 40px;
  text-shadow: 0 0 10px rgba(255, 0, 255, 0.5);
}

.team-highlight {
  background: rgba(0, 255, 136, 0.2);
  border: 1px solid rgba(0, 255, 136, 0.4);
}

.team-highlight td {
  color: #00ff88;
  font-weight: 700;
}

@media (max-width: 768px) {
  .sidebar {
    width: 70px;
  }
  .main-content {
    margin-left: 70px;
  }
  .match-teams {
    grid-template-columns: 1fr;
    gap: 15px;
  }
}
</style>
</head>
<body>

<div class="container">
  <aside class="sidebar">
    <h2>Gamers Arena</h2>
    <p class="subtitle">Level Up Your Game</p>
    <ul class="nav">
      <li><a href="dashboard.jsp">Dashboard</a></li>
      <li><a href="profile.jsp">Profile</a></li>
      <li><a href="performance.jsp">Stats</a></li>
      <li><a href="schedule.jsp">Tournaments</a></li>
      <li><a href="matches.jsp" class="active">Matches</a></li>
      <li><a href="messages.jsp">Messages</a></li>
      <li><a href="logout.jsp">Logout</a></li>
    </ul>
  </aside>

  <main class="main-content">
    <div class="page-title">
      <h1>Match Center</h1>
      <p>View all matches, results and leaderboard</p>
    </div>

    <div class="team-stats">
      <div class="stat-box">
        <div class="stat-value">45</div>
        <div class="stat-label">Wins</div>
      </div>
      <div class="stat-box">
        <div class="stat-value">75</div>
        <div class="stat-label">Losses</div>
      </div>
      <div class="stat-box">
        <div class="stat-value">37.5%</div>
        <div class="stat-label">Win Rate</div>
      </div>
      <div class="stat-box">
        <div class="stat-value">856</div>
        <div class="stat-label">Total Kills</div>
      </div>
      <div class="stat-box">
        <div class="stat-value">2.8</div>
        <div class="stat-label">K/D Ratio</div>
      </div>
    </div>

    <div class="matches-section">
      <div class="section-header">
        <h2>Upcoming Matches</h2>
      </div>

      <div class="match-card">
        <div class="match-header">
          <span class="match-competition">Cyber Showdown Finals</span>
          <span class="match-date">26 Nov 2024 | 6:00 PM | Online</span>
        </div>
        <div class="match-teams">
          <div class="team">
            <div class="team-logo">US</div>
            <div class="team-name">Our Squad</div>
          </div>
          <div class="match-score">
            <div class="vs">VS</div>
          </div>
          <div class="team">
            <div class="team-logo">PX</div>
            <div class="team-name">Phoenix Squad</div>
          </div>
        </div>
        <div class="match-result result-upcoming">Championship Finals</div>
        <div class="match-details">
          <div class="detail-item">
            <div class="detail-label">Format</div>
            <div class="detail-value">BO5</div>
          </div>
          <div class="detail-item">
            <div class="detail-label">Prize Pool</div>
            <div class="detail-value">$5000</div>
          </div>
          <div class="detail-item">
            <div class="detail-label">Mode</div>
            <div class="detail-value">Squad</div>
          </div>
        </div>
      </div>

      <div class="match-card">
        <div class="match-header">
          <span class="match-competition">Regional Qualifiers</span>
          <span class="match-date">28 Nov 2024 | 9:00 PM | LAN Event</span>
        </div>
        <div class="match-teams">
          <div class="team">
            <div class="team-logo">US</div>
            <div class="team-name">Our Squad</div>
          </div>
          <div class="match-score">
            <div class="vs">VS</div>
          </div>
          <div class="team">
            <div class="team-logo">TH</div>
            <div class="team-name">Thunder Elite</div>
          </div>
        </div>
        <div class="match-result result-upcoming">Qualifier Round</div>
      </div>
    </div>

    <div class="matches-section">
      <div class="section-header">
        <h2>Recent Results</h2>
      </div>

      <div class="match-card">
        <div class="match-header">
          <span class="match-competition">Arena Masters League</span>
          <span class="match-date">20 Nov 2024 | Online</span>
        </div>
        <div class="match-teams">
          <div class="team">
            <div class="team-logo">US</div>
            <div class="team-name">Our Squad</div>
          </div>
          <div class="match-score">
            <div class="score">
              <span>2</span>
              <span style="font-size: 24px; color: #ff00ff;">-</span>
              <span>0</span>
            </div>
          </div>
          <div class="team">
            <div class="team-logo">WR</div>
            <div class="team-name">Warriors Team</div>
          </div>
        </div>
        <div class="match-result result-won">Victory Royale</div>
        <div class="player-performance">
          <h4>Your Performance</h4>
          <div class="player-stats">
            <span>Kills: 12</span>
            <span>Deaths: 4</span>
            <span>Assists: 3</span>
            <span>Damage: 2450</span>
            <span>MVP</span>
          </div>
        </div>
      </div>

      <div class="match-card">
        <div class="match-header">
          <span class="match-competition">Tournament Semifinals</span>
          <span class="match-date">15 Nov 2024 | LAN Event</span>
        </div>
        <div class="match-teams">
          <div class="team">
            <div class="team-logo">US</div>
            <div class="team-name">Our Squad</div>
          </div>
          <div class="match-score">
            <div class="score">
              <span>2</span>
              <span style="font-size: 24px; color: #ff00ff;">-</span>
              <span>1</span>
            </div>
          </div>
          <div class="team">
            <div class="team-logo">TH</div>
            <div class="team-name">Thunder Elite</div>
          </div>
        </div>
        <div class="match-result result-won">Victory Royale</div>
        <div class="player-performance">
          <h4>Your Performance</h4>
          <div class="player-stats">
            <span>Kills: 18</span>
            <span>Deaths: 6</span>
            <span>Assists: 5</span>
            <span>Damage: 3200</span>
            <span>Top Fragger</span>
          </div>
        </div>
      </div>

      <div class="match-card">
        <div class="match-header">
          <span class="match-competition">Ranked Match</span>
          <span class="match-date">10 Nov 2024 | Online</span>
        </div>
        <div class="match-teams">
          <div class="team">
            <div class="team-logo">US</div>
            <div class="team-name">Our Squad</div>
          </div>
          <div class="match-score">
            <div class="score">
              <span>1</span>
              <span style="font-size: 24px; color: #ff00ff;">-</span>
              <span>2</span>
            </div>
          </div>
          <div class="team">
            <div class="team-logo">PX</div>
            <div class="team-name">Phoenix Squad</div>
          </div>
        </div>
        <div class="match-result result-lost">Defeat</div>
        <div class="player-performance">
          <h4>Your Performance</h4>
          <div class="player-stats">
            <span>Kills: 8</span>
            <span>Deaths: 7</span>
            <span>Assists: 2</span>
            <span>Damage: 1850</span>
          </div>
        </div>
      </div>
    </div>

    <div class="standings">
      <h3>Regional Leaderboard</h3>
      <table class="standings-table">
        <thead>
          <tr>
            <th>Rank</th>
            <th>Team</th>
            <th>Matches</th>
            <th>Wins</th>
            <th>Losses</th>
            <th>K/D</th>
            <th>Points</th>
          </tr>
        </thead>
        <tbody>
          <tr>
            <td class="position">1</td>
            <td>Phoenix Squad</td>
            <td>150</td>
            <td>98</td>
            <td>52</td>
            <td>3.2</td>
            <td><strong>9850</strong></td>
          </tr>
          <tr class="team-highlight">
            <td class="position">2</td>
            <td><strong>Our Squad</strong></td>
            <td>120</td>
            <td>45</td>
            <td>75</td>
            <td>2.8</td>
            <td><strong>8450</strong></td>
          </tr>
          <tr>
            <td class="position">3</td>
            <td>Thunder Elite</td>
            <td>140</td>
            <td>82</td>
            <td>58</td>
            <td>2.9</td>
            <td><strong>8200</strong></td>
          </tr>
          <tr>
            <td class="position">4</td>
            <td>Warriors Team</td>
            <td>135</td>
            <td>75</td>
            <td>60</td>
            <td>2.5</td>
            <td><strong>7800</strong></td>
          </tr>
          <tr>
            <td class="position">5</td>
            <td>Dark Snipers</td>
            <td>125</td>
            <td>68</td>
            <td>57</td>
            <td>2.4</td>
            <td><strong>7200</strong></td>
          </tr>
        </tbody>
      </table>
    </div>
  </main>
</div>

</body>
</html>