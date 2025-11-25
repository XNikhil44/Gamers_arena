<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Performance Stats - Gamers Arena</title>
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

.stats-overview {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
  gap: 20px;
  margin-bottom: 30px;
}

.stat-box {
  background: rgba(20, 20, 40, 0.95);
  padding: 25px;
  border-radius: 15px;
  box-shadow: 0 0 30px rgba(0, 255, 136, 0.2);
  text-align: center;
  transition: all 0.3s ease;
  border: 2px solid rgba(0, 255, 136, 0.3);
}

.stat-box:hover {
  transform: translateY(-5px);
  box-shadow: 0 0 40px rgba(0, 255, 136, 0.4);
  border-color: #00ff88;
}

.stat-icon {
  font-size: 40px;
  margin-bottom: 10px;
  color: #00ff88;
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

.performance-grid {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 20px;
  margin-bottom: 30px;
}

.performance-card {
  background: rgba(20, 20, 40, 0.95);
  padding: 25px;
  border-radius: 15px;
  box-shadow: 0 0 30px rgba(0, 255, 136, 0.2);
  border: 2px solid rgba(0, 255, 136, 0.3);
}

.performance-card h3 {
  color: #00ff88;
  margin-bottom: 20px;
  font-size: 20px;
  font-weight: 800;
  text-transform: uppercase;
  letter-spacing: 2px;
  text-shadow: 0 0 15px rgba(0, 255, 136, 0.5);
}

.progress-item {
  margin-bottom: 20px;
}

.progress-header {
  display: flex;
  justify-content: space-between;
  margin-bottom: 8px;
  font-size: 14px;
}

.progress-label {
  color: rgba(255, 255, 255, 0.7);
  font-weight: 600;
  text-transform: uppercase;
  letter-spacing: 1px;
}

.progress-value {
  color: #ff00ff;
  font-weight: 700;
  text-shadow: 0 0 10px rgba(255, 0, 255, 0.5);
}

.progress-bar {
  height: 10px;
  background: rgba(0, 255, 136, 0.1);
  border-radius: 10px;
  overflow: hidden;
  border: 1px solid rgba(0, 255, 136, 0.3);
}

.progress-fill {
  height: 100%;
  background: linear-gradient(90deg, #00ff88, #ff00ff);
  border-radius: 10px;
  transition: width 0.5s ease;
  box-shadow: 0 0 10px rgba(0, 255, 136, 0.6);
}

.match-history {
  background: rgba(20, 20, 40, 0.95);
  padding: 25px;
  border-radius: 15px;
  box-shadow: 0 0 30px rgba(0, 255, 136, 0.2);
  border: 2px solid rgba(0, 255, 136, 0.3);
}

.match-history h3 {
  color: #00ff88;
  margin-bottom: 20px;
  font-size: 20px;
  font-weight: 800;
  text-transform: uppercase;
  letter-spacing: 2px;
  text-shadow: 0 0 15px rgba(0, 255, 136, 0.5);
}

.match-item {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 15px 20px;
  background: rgba(0, 255, 136, 0.05);
  border-radius: 8px;
  margin-bottom: 10px;
  border-left: 4px solid #00ff88;
  transition: all 0.3s ease;
}

.match-item:hover {
  background: rgba(0, 255, 136, 0.15);
  transform: translateX(5px);
  box-shadow: 0 0 20px rgba(0, 255, 136, 0.3);
}

.match-date {
  color: rgba(255, 255, 255, 0.5);
  font-size: 12px;
  font-weight: 600;
  text-transform: uppercase;
  letter-spacing: 1px;
}

.match-opponent {
  font-weight: 700;
  color: #ffffff;
  font-size: 15px;
  margin-top: 5px;
  text-transform: uppercase;
  letter-spacing: 1px;
}

.match-stats {
  display: flex;
  gap: 15px;
  font-size: 13px;
  font-weight: 600;
  align-items: center;
  text-transform: uppercase;
  letter-spacing: 1px;
}

.match-stats span {
  color: rgba(255, 255, 255, 0.7);
}

.match-result {
  padding: 6px 14px;
  border-radius: 5px;
  font-weight: 700;
  font-size: 12px;
  text-transform: uppercase;
  letter-spacing: 1px;
}

.win {
  background: rgba(0, 255, 136, 0.2);
  color: #00ff88;
  border: 1px solid rgba(0, 255, 136, 0.4);
  box-shadow: 0 0 10px rgba(0, 255, 136, 0.3);
}

.loss {
  background: rgba(255, 0, 100, 0.2);
  color: #ff0064;
  border: 1px solid rgba(255, 0, 100, 0.4);
  box-shadow: 0 0 10px rgba(255, 0, 100, 0.3);
}

.draw {
  background: rgba(255, 0, 255, 0.2);
  color: #ff00ff;
  border: 1px solid rgba(255, 0, 255, 0.4);
  box-shadow: 0 0 10px rgba(255, 0, 255, 0.3);
}

@media (max-width: 768px) {
  .sidebar {
    width: 70px;
  }
  .main-content {
    margin-left: 70px;
  }
  .performance-grid {
    grid-template-columns: 1fr;
  }
  .match-stats {
    flex-direction: column;
    gap: 5px;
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
      <li><a href="performance.jsp" class="active">Stats</a></li>
      <li><a href="schedule.jsp">Tournaments</a></li>
      <li><a href="matches.jsp">Matches</a></li>
      <li><a href="messages.jsp">Messages</a></li>
      <li><a href="logout.jsp">Logout</a></li>
    </ul>
  </aside>

  <main class="main-content">
    <div class="page-title">
      <h1>Performance Stats</h1>
      <p>Track your gaming progress and statistics</p>
    </div>

    <div class="stats-overview">
      <div class="stat-box">
        <div class="stat-icon">K</div>
        <div class="stat-value">856</div>
        <div class="stat-label">Total Kills</div>
      </div>
      <div class="stat-box">
        <div class="stat-icon">D</div>
        <div class="stat-value">305</div>
        <div class="stat-label">Deaths</div>
      </div>
      <div class="stat-box">
        <div class="stat-icon">R</div>
        <div class="stat-value">2.8</div>
        <div class="stat-label">K/D Ratio</div>
      </div>
      <div class="stat-box">
        <div class="stat-icon">W</div>
        <div class="stat-value">45</div>
        <div class="stat-label">Total Wins</div>
      </div>
    </div>

    <div class="performance-grid">
      <div class="performance-card">
        <h3>Skill Metrics</h3>
        <div class="progress-item">
          <div class="progress-header">
            <span class="progress-label">Aim Accuracy</span>
            <span class="progress-value">78%</span>
          </div>
          <div class="progress-bar">
            <div class="progress-fill" style="width: 78%"></div>
          </div>
        </div>
        <div class="progress-item">
          <div class="progress-header">
            <span class="progress-label">Reaction Time</span>
            <span class="progress-value">85%</span>
          </div>
          <div class="progress-bar">
            <div class="progress-fill" style="width: 85%"></div>
          </div>
        </div>
        <div class="progress-item">
          <div class="progress-header">
            <span class="progress-label">Strategy</span>
            <span class="progress-value">72%</span>
          </div>
          <div class="progress-bar">
            <div class="progress-fill" style="width: 72%"></div>
          </div>
        </div>
        <div class="progress-item">
          <div class="progress-header">
            <span class="progress-label">Teamwork</span>
            <span class="progress-value">65%</span>
          </div>
          <div class="progress-bar">
            <div class="progress-fill" style="width: 65%"></div>
          </div>
        </div>
        <div class="progress-item">
          <div class="progress-header">
            <span class="progress-label">Consistency</span>
            <span class="progress-value">90%</span>
          </div>
          <div class="progress-bar">
            <div class="progress-fill" style="width: 90%"></div>
          </div>
        </div>
      </div>

      <div class="performance-card">
        <h3>Monthly Progress</h3>
        <div class="progress-item">
          <div class="progress-header">
            <span class="progress-label">November</span>
            <span class="progress-value">15 Wins</span>
          </div>
          <div class="progress-bar">
            <div class="progress-fill" style="width: 80%"></div>
          </div>
        </div>
        <div class="progress-item">
          <div class="progress-header">
            <span class="progress-label">October</span>
            <span class="progress-value">18 Wins</span>
          </div>
          <div class="progress-bar">
            <div class="progress-fill" style="width: 100%"></div>
          </div>
        </div>
        <div class="progress-item">
          <div class="progress-header">
            <span class="progress-label">September</span>
            <span class="progress-value">12 Wins</span>
          </div>
          <div class="progress-bar">
            <div class="progress-fill" style="width: 60%"></div>
          </div>
        </div>
        <div class="progress-item">
          <div class="progress-header">
            <span class="progress-label">Total Hours</span>
            <span class="progress-value">342 hrs</span>
          </div>
          <div class="progress-bar">
            <div class="progress-fill" style="width: 75%"></div>
          </div>
        </div>
        <div class="progress-item">
          <div class="progress-header">
            <span class="progress-label">Win Rate</span>
            <span class="progress-value">37.5%</span>
          </div>
          <div class="progress-bar">
            <div class="progress-fill" style="width: 37.5%"></div>
          </div>
        </div>
      </div>
    </div>

    <div class="match-history">
      <h3>Recent Match History</h3>
      <div class="match-item">
        <div>
          <div class="match-date">20 Nov 2024</div>
          <div class="match-opponent">Squad Battle Royale</div>
        </div>
        <div class="match-stats">
          <span>12 Kills</span>
          <span>3 Assists</span>
          <span class="match-result win">Victory</span>
        </div>
      </div>
      <div class="match-item">
        <div>
          <div class="match-date">15 Nov 2024</div>
          <div class="match-opponent">Team Deathmatch</div>
        </div>
        <div class="match-stats">
          <span>18 Kills</span>
          <span>5 Assists</span>
          <span class="match-result win">Victory</span>
        </div>
      </div>
      <div class="match-item">
        <div>
          <div class="match-date">10 Nov 2024</div>
          <div class="match-opponent">Ranked Match</div>
        </div>
        <div class="match-stats">
          <span>8 Kills</span>
          <span>2 Assists</span>
          <span class="match-result draw">Draw</span>
        </div>
      </div>
      <div class="match-item">
        <div>
          <div class="match-date">05 Nov 2024</div>
          <div class="match-opponent">Tournament Qualifier</div>
        </div>
        <div class="match-stats">
          <span>15 Kills</span>
          <span>4 Assists</span>
          <span class="match-result win">Victory</span>
        </div>
      </div>
      <div class="match-item">
        <div>
          <div class="match-date">01 Nov 2024</div>
          <div class="match-opponent">Arena Challenge</div>
        </div>
        <div class="match-stats">
          <span>6 Kills</span>
          <span>1 Assist</span>
          <span class="match-result loss">Defeat</span>
        </div>
      </div>
    </div>
  </main>
</div>

</body>
</html>