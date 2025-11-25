<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Matches - Gaming Hub</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #0f0f23 0%, #1a0b2e 50%, #16213e 100%);
            min-height: 100vh;
            color: white;
        }

        /* Animated Background */
        .bg-animation {
            position: fixed;
            inset: 0;
            pointer-events: none;
            overflow: hidden;
            z-index: 0;
        }

        .bg-circle {
            position: absolute;
            border-radius: 50%;
            filter: blur(80px);
            opacity: 0.1;
        }

        .bg-circle-1 {
            width: 400px;
            height: 400px;
            background: #9333ea;
            top: 0;
            left: 0;
            animation: float 8s ease-in-out infinite;
        }

        .bg-circle-2 {
            width: 400px;
            height: 400px;
            background: #06b6d4;
            bottom: 0;
            right: 0;
            animation: float 10s ease-in-out infinite reverse;
        }

        @keyframes float {
            0%, 100% { transform: translate(0, 0); }
            50% { transform: translate(50px, 50px); }
        }

        .container {
            display: flex;
            min-height: 100vh;
            position: relative;
            z-index: 1;
        }

        /* Sidebar */
        .sidebar {
            width: 280px;
            background: rgba(15, 15, 35, 0.95);
            border-right: 1px solid rgba(147, 51, 234, 0.2);
            padding: 30px 0;
            position: fixed;
            height: 100vh;
            overflow-y: auto;
        }

        .sidebar-header {
            padding: 0 24px 24px;
            border-bottom: 1px solid rgba(147, 51, 234, 0.2);
            margin-bottom: 24px;
        }

        .logo {
            display: flex;
            align-items: center;
            gap: 12px;
            margin-bottom: 24px;
        }

        .logo-icon {
            font-size: 32px;
        }

        .logo-text {
            font-size: 24px;
            font-weight: 900;
            background: linear-gradient(90deg, #a855f7 0%, #06b6d4 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .profile-card {
            background: linear-gradient(135deg, rgba(147, 51, 234, 0.2) 0%, rgba(6, 182, 212, 0.2) 100%);
            border: 1px solid rgba(147, 51, 234, 0.3);
            border-radius: 12px;
            padding: 20px;
            text-align: center;
        }

        .profile-avatar {
            font-size: 48px;
            margin-bottom: 12px;
        }

        .profile-name {
            font-size: 18px;
            font-weight: 700;
            margin-bottom: 4px;
        }

        .profile-level {
            color: #a855f7;
            font-size: 14px;
            margin-bottom: 12px;
        }

        .profile-rank {
            background: rgba(15, 15, 35, 0.5);
            padding: 8px;
            border-radius: 8px;
            color: #06b6d4;
            font-weight: 700;
        }

        .nav {
            list-style: none;
            padding: 0 16px;
        }

        .nav-item {
            margin-bottom: 8px;
        }

        .nav-link {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 12px 16px;
            color: #cbd5e1;
            text-decoration: none;
            border-radius: 8px;
            transition: all 0.3s ease;
            border-left: 3px solid transparent;
        }

        .nav-link:hover {
            background: rgba(30, 30, 60, 0.5);
            color: white;
        }

        .nav-link.active {
            background: #9333ea;
            color: white;
            border-left-color: #06b6d4;
        }

        /* Main Content */
        .main-content {
            flex: 1;
            margin-left: 280px;
            padding: 30px;
        }

        .page-header {
            background: linear-gradient(135deg, rgba(147, 51, 234, 0.2) 0%, rgba(6, 182, 212, 0.2) 100%);
            border: 1px solid rgba(147, 51, 234, 0.3);
            border-radius: 16px;
            padding: 30px;
            margin-bottom: 30px;
            backdrop-filter: blur(10px);
        }

        .header-title {
            font-size: 36px;
            font-weight: 900;
            margin-bottom: 8px;
        }

        .header-subtitle {
            color: #a855f7;
            font-size: 18px;
        }

        /* Match Filters */
        .match-filters {
            display: flex;
            gap: 16px;
            margin-bottom: 24px;
            flex-wrap: wrap;
        }

        .filter-btn {
            padding: 10px 20px;
            background: rgba(30, 30, 60, 0.5);
            border: 1px solid rgba(147, 51, 234, 0.3);
            border-radius: 8px;
            color: #cbd5e1;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .filter-btn:hover, .filter-btn.active {
            background: #9333ea;
            color: white;
            border-color: #9333ea;
        }

        /* Matches List */
        .matches-list {
            display: flex;
            flex-direction: column;
            gap: 16px;
            margin-bottom: 30px;
        }

        .match-card {
            background: rgba(30, 30, 60, 0.5);
            border: 1px solid rgba(147, 51, 234, 0.3);
            border-radius: 12px;
            padding: 20px;
            backdrop-filter: blur(10px);
            transition: all 0.3s ease;
        }

        .match-card:hover {
            border-color: #9333ea;
            transform: translateY(-2px);
        }

        .match-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 16px;
        }

        .match-game {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .game-icon {
            width: 40px;
            height: 40px;
            border-radius: 8px;
            background: linear-gradient(135deg, #9333ea 0%, #06b6d4 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 18px;
        }

        .game-info h3 {
            font-size: 18px;
            font-weight: 700;
        }

        .game-info .mode {
            color: #94a3b8;
            font-size: 14px;
        }

        .match-result {
            padding: 8px 16px;
            border-radius: 20px;
            font-weight: 700;
            font-size: 14px;
        }

        .result-win {
            background: rgba(34, 197, 94, 0.2);
            color: #4ade80;
            border: 1px solid rgba(34, 197, 94, 0.3);
        }

        .result-loss {
            background: rgba(239, 68, 68, 0.2);
            color: #ef4444;
            border: 1px solid rgba(239, 68, 68, 0.3);
        }

        .match-details {
            display: grid;
            grid-template-columns: 2fr 1fr 2fr;
            gap: 20px;
            align-items: center;
        }

        .team {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .team-score {
            font-size: 24px;
            font-weight: 900;
        }

        .team-name {
            font-weight: 600;
        }

        .vs {
            text-align: center;
            color: #94a3b8;
            font-weight: 700;
        }

        .match-stats {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 12px;
            margin-top: 16px;
            padding-top: 16px;
            border-top: 1px solid rgba(100, 100, 150, 0.3);
        }

        .stat {
            text-align: center;
        }

        .stat-value {
            font-size: 16px;
            font-weight: 700;
            margin-bottom: 4px;
        }

        .stat-label {
            font-size: 12px;
            color: #94a3b8;
        }

        .value-cyan { color: #06b6d4; }
        .value-purple { color: #a855f7; }
        .value-green { color: #4ade80; }
        .value-yellow { color: #facc15; }

        .match-meta {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-top: 16px;
            padding-top: 16px;
            border-top: 1px solid rgba(100, 100, 150, 0.3);
            color: #94a3b8;
            font-size: 14px;
        }

        /* Quick Stats */
        .quick-stats {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 16px;
        }

        .stat-card {
            background: linear-gradient(135deg, rgba(147, 51, 234, 0.2) 0%, rgba(6, 182, 212, 0.2) 100%);
            border: 1px solid rgba(147, 51, 234, 0.3);
            border-radius: 12px;
            padding: 24px;
            text-align: center;
            backdrop-filter: blur(10px);
        }

        .stat-icon {
            font-size: 32px;
            margin-bottom: 12px;
        }

        .stat-number {
            font-size: 28px;
            font-weight: 900;
            margin-bottom: 4px;
        }

        .stat-desc {
            color: #94a3b8;
            font-size: 13px;
        }
    </style>
</head>
<body>

<div class="bg-animation">
    <div class="bg-circle bg-circle-1"></div>
    <div class="bg-circle bg-circle-2"></div>
</div>

<div class="container">
    <aside class="sidebar">
        <div class="sidebar-header">
            <div class="logo">
                <span class="logo-icon">🎮</span>
                <span class="logo-text">GAMER HUB</span>
            </div>

            <div class="profile-card">
                <div class="profile-avatar">🎮</div>
                <div class="profile-name">ShadowHunter</div>
                <div class="profile-level">Level 47</div>
                <div class="profile-rank">Platinum</div>
            </div>
        </div>

        <ul class="nav">
            <li class="nav-item">
                <a href="dashboard.jsp" class="nav-link">
                    <span>🏆</span>
                    <span>Dashboard</span>
                </a>
            </li>
            <li class="nav-item">
                <a href="profile.jsp" class="nav-link">
                    <span>👤</span>
                    <span>Profile</span>
                </a>
            </li>
            <li class="nav-item">
                <a href="mygames.jsp" class="nav-link">
                    <span>🎮</span>
                    <span>My Games</span>
                </a>
            </li>
            <li class="nav-item">
                <a href="matches.jsp" class="nav-link active">
                    <span>⚔️</span>
                    <span>Matches</span>
                </a>
            </li>
            <li class="nav-item">
                <a href="achievements.jsp" class="nav-link">
                    <span>⭐</span>
                    <span>Achievements</span>
                </a>
            </li>
            <li class="nav-item">
                <a href="statistics.jsp" class="nav-link">
                    <span>📊</span>
                    <span>Statistics</span>
                </a>
            </li>
            <li class="nav-item">
                <a href="friends.jsp" class="nav-link">
                    <span>👥</span>
                    <span>Friends</span>
                </a>
            </li>
        </ul>
    </aside>

    <main class="main-content">
        <div class="page-header">
            <h1 class="header-title">Match History</h1>
            <p class="header-subtitle">Your recent gaming matches and performance</p>
        </div>

        <div class="match-filters">
            <button class="filter-btn active">All Games</button>
            <button class="filter-btn">Valorant</button>
            <button class="filter-btn">Apex Legends</button>
            <button class="filter-btn">CS:GO</button>
            <button class="filter-btn">Fortnite</button>
        </div>

        <div class="matches-list">
            <!-- Match 1 -->
            <div class="match-card">
                <div class="match-header">
                    <div class="match-game">
                        <div class="game-icon">🔫</div>
                        <div class="game-info">
                            <h3>Valorant</h3>
                            <p class="mode">Competitive • Haven</p>
                        </div>
                    </div>
                    <div class="match-result result-win">VICTORY</div>
                </div>
                <div class="match-details">
                    <div class="team">
                        <div class="team-score value-green">13</div>
                        <div class="team-name">Team Shadow</div>
                    </div>
                    <div class="vs">VS</div>
                    <div class="team">
                        <div class="team-name">Team Phantom</div>
                        <div class="team-score">7</div>
                    </div>
                </div>
                <div class="match-stats">
                    <div class="stat">
                        <div class="stat-value value-cyan">27</div>
                        <div class="stat-label">Kills</div>
                    </div>
                    <div class="stat">
                        <div class="stat-value">8</div>
                        <div class="stat-label">Deaths</div>
                    </div>
                    <div class="stat">
                        <div class="stat-value value-purple">5</div>
                        <div class="stat-label">Assists</div>
                    </div>
                    <div class="stat">
                        <div class="stat-value value-yellow">MVP</div>
                        <div class="stat-label">Rating</div>
                    </div>
                </div>
                <div class="match-meta">
                    <span>45 minutes ago</span>
                    <span>Duration: 28:15</span>
                </div>
            </div>

            <!-- Match 2 -->
            <div class="match-card">
                <div class="match-header">
                    <div class="match-game">
                        <div class="game-icon">🏃</div>
                        <div class="game-info">
                            <h3>Apex Legends</h3>
                            <p class="mode">Ranked • World's Edge</p>
                        </div>
                    </div>
                    <div class="match-result result-win">VICTORY</div>
                </div>
                <div class="match-details">
                    <div class="team">
                        <div class="team-score value-green">#1</div>
                        <div class="team-name">Squad Shadow</div>
                    </div>
                    <div class="vs">SQUAD</div>
                    <div class="team">
                        <div class="team-name">19 Squads</div>
                        <div class="team-score">Eliminated</div>
                    </div>
                </div>
                <div class="match-stats">
                    <div class="stat">
                        <div class="stat-value value-cyan">11</div>
                        <div class="stat-label">Kills</div>
                    </div>
                    <div class="stat">
                        <div class="stat-value">2,840</div>
                        <div class="stat-label">Damage</div>
                    </div>
                    <div class="stat">
                        <div class="stat-value value-purple">3</div>
                        <div class="stat-label">Revives</div>
                    </div>
                    <div class="stat">
                        <div class="stat-value value-yellow">Champion</div>
                        <div class="stat-label">Rank</div>
                    </div>
                </div>
                <div class="match-meta">
                    <span>2 hours ago</span>
                    <span>Duration: 18:32</span>
                </div>
            </div>

            <!-- Match 3 -->
            <div class="match-card">
                <div class="match-header">
                    <div class="match-game">
                        <div class="game-icon">💣</div>
                        <div class="game-info">
                            <h3>CS:GO</h3>
                            <p class="mode">Competitive • Mirage</p>
                        </div>
                    </div>
                    <div class="match-result result-loss">DEFEAT</div>
                </div>
                <div class="match-details">
                    <div class="team">
                        <div class="team-score">14</div>
                        <div class="team-name">Team Shadow</div>
                    </div>
                    <div class="vs">VS</div>
                    <div class="team">
                        <div class="team-name">Team Elite</div>
                        <div class="team-score value-green">16</div>
                    </div>
                </div>
                <div class="match-stats">
                    <div class="stat">
                        <div class="stat-value value-cyan">32</div>
                        <div class="stat-label">Kills</div>
                    </div>
                    <div class="stat">
                        <div class="stat-value">18</div>
                        <div class="stat-label">Deaths</div>
                    </div>
                    <div class="stat">
                        <div class="stat-value value-purple">4</div>
                        <div class="stat-label">Assists</div>
                    </div>
                    <div class="stat">
                        <div class="stat-value value-yellow">1.78</div>
                        <div class="stat-label">K/D Ratio</div>
                    </div>
                </div>
                <div class="match-meta">
                    <span>5 hours ago</span>
                    <span>Duration: 42:10</span>
                </div>
            </div>

            <!-- Match 4 -->
            <div class="match-card">
                <div class="match-header">
                    <div class="match-game">
                        <div class="game-icon">🏹</div>
                        <div class="game-info">
                            <h3>Fortnite</h3>
                            <p class="mode">Arena • Solo</p>
                        </div>
                    </div>
                    <div class="match-result result-win">VICTORY ROYALE</div>
                </div>
                <div class="match-details">
                    <div class="team">
                        <div class="team-score value-green">#1</div>
                        <div class="team-name">ShadowHunter</div>
                    </div>
                    <div class="vs">SOLO</div>
                    <div class="team">
                        <div class="team-name">99 Players</div>
                        <div class="team-score">Eliminated</div>
                    </div>
                </div>
                <div class="match-stats">
                    <div class="stat">
                        <div class="stat-value value-cyan">14</div>
                        <div class="stat-label">Eliminations</div>
                    </div>
                    <div class="stat">
                        <div class="stat-value">2,150</div>
                        <div class="stat-label">Damage</div>
                    </div>
                    <div class="stat">
                        <div class="stat-value value-purple">7</div>
                        <div class="stat-label">Chests</div>
                    </div>
                    <div class="stat">
                        <div class="stat-value value-yellow">Champion</div>
                        <div class="stat-label">Division</div>
                    </div>
                </div>
                <div class="match-meta">
                    <span>1 day ago</span>
                    <span>Duration: 22:45</span>
                </div>
            </div>
        </div>

        <div class="quick-stats">
            <div class="stat-card">
                <div class="stat-icon">⚔️</div>
                <div class="stat-number">1,240</div>
                <div class="stat-desc">Total Matches</div>
            </div>
            <div class="stat-card">
                <div class="stat-icon">🏆</div>
                <div class="stat-number">856</div>
                <div class="stat-desc">Matches Won</div>
            </div>
            <div class="stat-card">
                <div class="stat-icon">📈</div>
                <div class="stat-number">69%</div>
                <div class="stat-desc">Win Rate</div>
            </div>
            <div class="stat-card">
                <div class="stat-icon">🔥</div>
                <div class="stat-number">12</div>
                <div class="stat-desc">Win Streak</div>
            </div>
        </div>
    </main>
</div>

</body>
</html>