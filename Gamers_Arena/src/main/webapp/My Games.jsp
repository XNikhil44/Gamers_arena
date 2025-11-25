<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Games - Gaming Hub</title>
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

        /* Games Grid */
        .games-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 24px;
            margin-bottom: 30px;
        }

        .game-card {
            background: rgba(30, 30, 60, 0.5);
            border: 1px solid rgba(147, 51, 234, 0.3);
            border-radius: 16px;
            padding: 24px;
            backdrop-filter: blur(10px);
            transition: all 0.3s ease;
        }

        .game-card:hover {
            transform: translateY(-5px);
            border-color: #9333ea;
            box-shadow: 0 10px 30px rgba(147, 51, 234, 0.3);
        }

        .game-header {
            display: flex;
            align-items: center;
            gap: 16px;
            margin-bottom: 16px;
        }

        .game-icon {
            width: 60px;
            height: 60px;
            border-radius: 12px;
            background: linear-gradient(135deg, #9333ea 0%, #06b6d4 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 24px;
        }

        .game-info h3 {
            font-size: 20px;
            font-weight: 700;
            margin-bottom: 4px;
        }

        .game-info .genre {
            color: #94a3b8;
            font-size: 14px;
        }

        .game-stats {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 12px;
            margin-bottom: 20px;
        }

        .stat {
            text-align: center;
            padding: 12px;
            background: rgba(15, 15, 35, 0.5);
            border-radius: 8px;
        }

        .stat-value {
            font-size: 18px;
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

        .play-btn {
            width: 100%;
            padding: 12px;
            background: linear-gradient(90deg, #9333ea 0%, #06b6d4 100%);
            color: white;
            border: none;
            border-radius: 8px;
            font-weight: 700;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .play-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(147, 51, 234, 0.4);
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
                <a href="mygames.jsp" class="nav-link active">
                    <span>🎮</span>
                    <span>My Games</span>
                </a>
            </li>
            <li class="nav-item">
                <a href="matches.jsp" class="nav-link">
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
            <h1 class="header-title">My Games</h1>
            <p class="header-subtitle">Your gaming library and statistics</p>
        </div>

        <div class="games-grid">
            <!-- Valorant Card -->
            <div class="game-card">
                <div class="game-header">
                    <div class="game-icon">🔫</div>
                    <div class="game-info">
                        <h3>Valorant</h3>
                        <p class="genre">FPS • Tactical Shooter</p>
                    </div>
                </div>
                <div class="game-stats">
                    <div class="stat">
                        <div class="stat-value value-cyan">856</div>
                        <div class="stat-label">Wins</div>
                    </div>
                    <div class="stat">
                        <div class="stat-value value-purple">69%</div>
                        <div class="stat-label">Win Rate</div>
                    </div>
                    <div class="stat">
                        <div class="stat-value value-green">2.34</div>
                        <div class="stat-label">K/D Ratio</div>
                    </div>
                    <div class="stat">
                        <div class="stat-value value-yellow">Platinum</div>
                        <div class="stat-label">Rank</div>
                    </div>
                </div>
                <button class="play-btn">Launch Game</button>
            </div>

            <!-- Apex Legends Card -->
            <div class="game-card">
                <div class="game-header">
                    <div class="game-icon">🏃</div>
                    <div class="game-info">
                        <h3>Apex Legends</h3>
                        <p class="genre">Battle Royale • FPS</p>
                    </div>
                </div>
                <div class="game-stats">
                    <div class="stat">
                        <div class="stat-value value-cyan">324</div>
                        <div class="stat-label">Wins</div>
                    </div>
                    <div class="stat">
                        <div class="stat-value value-purple">58%</div>
                        <div class="stat-label">Win Rate</div>
                    </div>
                    <div class="stat">
                        <div class="stat-value value-green">3.1</div>
                        <div class="stat-label">K/D Ratio</div>
                    </div>
                    <div class="stat">
                        <div class="stat-value value-yellow">Diamond</div>
                        <div class="stat-label">Rank</div>
                    </div>
                </div>
                <button class="play-btn">Launch Game</button>
            </div>

            <!-- CS:GO Card -->
            <div class="game-card">
                <div class="game-header">
                    <div class="game-icon">💣</div>
                    <div class="game-info">
                        <h3>CS:GO</h3>
                        <p class="genre">FPS • Tactical</p>
                    </div>
                </div>
                <div class="game-stats">
                    <div class="stat">
                        <div class="stat-value value-cyan">1,203</div>
                        <div class="stat-label">Wins</div>
                    </div>
                    <div class="stat">
                        <div class="stat-value value-purple">65%</div>
                        <div class="stat-label">Win Rate</div>
                    </div>
                    <div class="stat">
                        <div class="stat-value value-green">1.8</div>
                        <div class="stat-label">K/D Ratio</div>
                    </div>
                    <div class="stat">
                        <div class="stat-value value-yellow">MG2</div>
                        <div class="stat-label">Rank</div>
                    </div>
                </div>
                <button class="play-btn">Launch Game</button>
            </div>

            <!-- Fortnite Card -->
            <div class="game-card">
                <div class="game-header">
                    <div class="game-icon">🏹</div>
                    <div class="game-info">
                        <h3>Fortnite</h3>
                        <p class="genre">Battle Royale • Survival</p>
                    </div>
                </div>
                <div class="game-stats">
                    <div class="stat">
                        <div class="stat-value value-cyan">187</div>
                        <div class="stat-label">Victory Royales</div>
                    </div>
                    <div class="stat">
                        <div class="stat-value value-purple">42%</div>
                        <div class="stat-label">Win Rate</div>
                    </div>
                    <div class="stat">
                        <div class="stat-value value-green">2.5</div>
                        <div class="stat-label">K/D Ratio</div>
                    </div>
                    <div class="stat">
                        <div class="stat-value value-yellow">Champion</div>
                        <div class="stat-label">League</div>
                    </div>
                </div>
                <button class="play-btn">Launch Game</button>
            </div>

            <!-- League of Legends Card -->
            <div class="game-card">
                <div class="game-header">
                    <div class="game-icon">⚡</div>
                    <div class="game-info">
                        <h3>League of Legends</h3>
                        <p class="genre">MOBA • Strategy</p>
                    </div>
                </div>
                <div class="game-stats">
                    <div class="stat">
                        <div class="stat-value value-cyan">892</div>
                        <div class="stat-label">Wins</div>
                    </div>
                    <div class="stat">
                        <div class="stat-value value-purple">55%</div>
                        <div class="stat-label">Win Rate</div>
                    </div>
                    <div class="stat">
                        <div class="stat-value value-green">Gold I</div>
                        <div class="stat-label">Rank</div>
                    </div>
                    <div class="stat">
                        <div class="stat-value value-yellow">Mid</div>
                        <div class="stat-label">Main Role</div>
                    </div>
                </div>
                <button class="play-btn">Launch Game</button>
            </div>

            <!-- Overwatch 2 Card -->
            <div class="game-card">
                <div class="game-header">
                    <div class="game-icon">🛡️</div>
                    <div class="game-info">
                        <h3>Overwatch 2</h3>
                        <p class="genre">FPS • Hero Shooter</p>
                    </div>
                </div>
                <div class="game-stats">
                    <div class="stat">
                        <div class="stat-value value-cyan">567</div>
                        <div class="stat-label">Wins</div>
                    </div>
                    <div class="stat">
                        <div class="stat-value value-purple">61%</div>
                        <div class="stat-label">Win Rate</div>
                    </div>
                    <div class="stat">
                        <div class="stat-value value-green">2.8</div>
                        <div class="stat-label">K/D Ratio</div>
                    </div>
                    <div class="stat">
                        <div class="stat-value value-yellow">Diamond</div>
                        <div class="stat-label">Rank</div>
                    </div>
                </div>
                <button class="play-btn">Launch Game</button>
            </div>
        </div>

        <div class="quick-stats">
            <div class="stat-card">
                <div class="stat-icon">🎮</div>
                <div class="stat-number">6</div>
                <div class="stat-desc">Games Owned</div>
            </div>
            <div class="stat-card">
                <div class="stat-icon">⏱️</div>
                <div class="stat-number">2,847h</div>
                <div class="stat-desc">Total Playtime</div>
            </div>
            <div class="stat-card">
                <div class="stat-icon">🏆</div>
                <div class="stat-number">89</div>
                <div class="stat-desc">Total Trophies</div>
            </div>
            <div class="stat-card">
                <div class="stat-icon">⭐</div>
                <div class="stat-number">Level 47</div>
                <div class="stat-desc">Gamer Level</div>
            </div>
        </div>
    </main>
</div>

</body>
</html>