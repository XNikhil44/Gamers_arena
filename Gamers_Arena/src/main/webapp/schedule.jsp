<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Gamers Arena - Tournaments</title>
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

    @keyframes neonPulse {
      0%, 100% { box-shadow: 0 0 20px rgba(0, 255, 136, 0.3); }
      50% { box-shadow: 0 0 40px rgba(0, 255, 136, 0.6); }
    }

    @keyframes slideIn {
      from {
        opacity: 0;
        transform: translateY(20px);
      }
      to {
        opacity: 1;
        transform: translateY(0);
      }
    }

    body {
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
      background: linear-gradient(-45deg, #0a0e27, #1a1a2e, #16213e, #0f3460);
      background-size: 400% 400%;
      animation: gradientShift 15s ease infinite;
      min-height: 100vh;
      padding: 40px 20px;
    }

    .container {
      max-width: 1400px;
      margin: 0 auto;
    }

    /* Header Section */
    .page-header {
      background: rgba(20, 20, 40, 0.95);
      padding: 40px;
      border-radius: 20px;
      margin-bottom: 40px;
      border: 2px solid rgba(0, 255, 136, 0.3);
      box-shadow: 0 0 40px rgba(0, 255, 136, 0.2);
    }

    .page-header h1 {
      color: #00ff88;
      font-size: 48px;
      font-weight: 800;
      text-transform: uppercase;
      letter-spacing: 4px;
      margin-bottom: 15px;
      text-shadow: 0 0 30px rgba(0, 255, 136, 0.6);
    }

    .page-header p {
      color: rgba(255, 255, 255, 0.7);
      font-size: 18px;
      font-weight: 600;
      text-transform: uppercase;
      letter-spacing: 2px;
    }

    /* Filter Buttons */
    .filter-tabs {
      display: flex;
      gap: 20px;
      margin-bottom: 40px;
      flex-wrap: wrap;
    }

    .filter-btn {
      flex: 1;
      min-width: 200px;
      padding: 18px 30px;
      background: transparent;
      border: 2px solid rgba(0, 255, 136, 0.4);
      border-radius: 15px;
      color: rgba(255, 255, 255, 0.7);
      font-size: 16px;
      font-weight: 700;
      text-transform: uppercase;
      letter-spacing: 2px;
      cursor: pointer;
      transition: all 0.3s ease;
    }

    .filter-btn:hover {
      background: rgba(0, 255, 136, 0.1);
      border-color: #00ff88;
      color: #00ff88;
      transform: translateY(-2px);
      box-shadow: 0 0 20px rgba(0, 255, 136, 0.3);
    }

    .filter-btn.active {
      background: linear-gradient(135deg, #00ff88, #00cc6a);
      border-color: #00ff88;
      color: #0a0e27;
      box-shadow: 0 0 30px rgba(0, 255, 136, 0.5);
    }

    /* Events List */
    .events-list {
      display: flex;
      flex-direction: column;
      gap: 25px;
    }

    .event-card {
      background: rgba(20, 20, 40, 0.95);
      border: 2px solid rgba(0, 255, 136, 0.3);
      border-radius: 20px;
      padding: 35px;
      display: flex;
      gap: 30px;
      transition: all 0.3s ease;
      cursor: pointer;
      animation: slideIn 0.5s ease-out;
      position: relative;
      overflow: hidden;
    }

    .event-card::before {
      content: '';
      position: absolute;
      top: 0;
      left: 0;
      right: 0;
      height: 4px;
      background: linear-gradient(90deg, #00ff88, #ff00ff);
    }

    .event-card:hover {
      transform: translateX(10px);
      border-color: #00ff88;
      box-shadow: 0 0 40px rgba(0, 255, 136, 0.4);
      background: rgba(30, 30, 50, 0.95);
    }

    .event-card.hidden {
      display: none;
    }

    /* Date Box */
    .date-box {
      background: linear-gradient(135deg, #00ff88, #00cc6a);
      border-radius: 15px;
      padding: 20px;
      min-width: 140px;
      text-align: center;
      display: flex;
      flex-direction: column;
      justify-content: center;
      box-shadow: 0 0 30px rgba(0, 255, 136, 0.4);
    }

    .date-day {
      font-size: 48px;
      font-weight: 800;
      color: #0a0e27;
      line-height: 1;
      margin-bottom: 5px;
    }

    .date-month {
      font-size: 16px;
      font-weight: 700;
      color: #0a0e27;
      text-transform: uppercase;
      letter-spacing: 2px;
      margin-bottom: 10px;
    }

    .date-time {
      font-size: 14px;
      font-weight: 700;
      color: rgba(10, 14, 39, 0.8);
      padding-top: 10px;
      border-top: 2px solid rgba(10, 14, 39, 0.3);
    }

    /* Event Content */
    .event-content {
      flex: 1;
      display: flex;
      flex-direction: column;
      gap: 15px;
    }

    .event-type {
      display: inline-block;
      padding: 6px 16px;
      border-radius: 8px;
      font-size: 12px;
      font-weight: 700;
      text-transform: uppercase;
      letter-spacing: 1.5px;
      width: fit-content;
    }

    .event-type.tournament {
      background: rgba(0, 255, 136, 0.2);
      color: #00ff88;
      border: 1px solid rgba(0, 255, 136, 0.5);
    }

    .event-type.practice {
      background: rgba(255, 0, 255, 0.2);
      color: #ff00ff;
      border: 1px solid rgba(255, 0, 255, 0.5);
    }

    .event-type.scrims {
      background: rgba(0, 191, 255, 0.2);
      color: #00bfff;
      border: 1px solid rgba(0, 191, 255, 0.5);
    }

    .event-title {
      font-size: 28px;
      font-weight: 800;
      color: #00ff88;
      text-transform: uppercase;
      letter-spacing: 2px;
      text-shadow: 0 0 20px rgba(0, 255, 136, 0.4);
    }

    .event-meta {
      display: flex;
      gap: 20px;
      flex-wrap: wrap;
    }

    .meta-tag {
      padding: 8px 16px;
      background: rgba(0, 255, 136, 0.1);
      border: 1px solid rgba(0, 255, 136, 0.3);
      border-radius: 8px;
      color: rgba(255, 255, 255, 0.8);
      font-size: 13px;
      font-weight: 600;
      text-transform: uppercase;
      letter-spacing: 1px;
    }

    .event-description {
      color: rgba(255, 255, 255, 0.7);
      font-size: 15px;
      line-height: 1.6;
      font-weight: 500;
    }

    .event-actions {
      display: flex;
      gap: 15px;
      margin-top: 10px;
    }

    .btn {
      padding: 12px 28px;
      border: none;
      border-radius: 10px;
      font-size: 14px;
      font-weight: 700;
      text-transform: uppercase;
      letter-spacing: 1.5px;
      cursor: pointer;
      transition: all 0.3s ease;
    }

    .btn-primary {
      background: linear-gradient(135deg, #00ff88, #00cc6a);
      color: #0a0e27;
      box-shadow: 0 0 20px rgba(0, 255, 136, 0.4);
    }

    .btn-primary:hover {
      transform: translateY(-2px);
      box-shadow: 0 0 30px rgba(0, 255, 136, 0.6);
    }

    .btn-secondary {
      background: transparent;
      color: #00ff88;
      border: 2px solid #00ff88;
    }

    .btn-secondary:hover {
      background: rgba(0, 255, 136, 0.1);
      transform: translateY(-2px);
    }

    /* Responsive */
    @media (max-width: 768px) {
      .event-card {
        flex-direction: column;
        padding: 25px;
      }

      .date-box {
        min-width: 100%;
      }

      .page-header h1 {
        font-size: 32px;
      }

      .filter-tabs {
        flex-direction: column;
      }

      .filter-btn {
        min-width: 100%;
      }

      .event-title {
        font-size: 22px;
      }

      .event-actions {
        flex-direction: column;
      }

      .btn {
        width: 100%;
      }
    }
  </style>
</head>
<body>
  <div class="container">
    <!-- Page Header -->
    <div class="page-header">
      <h1>Tournaments</h1>
      <p>Upcoming Tournaments, Scrims and Practice Sessions</p>
    </div>

    <!-- Filter Tabs -->
    <div class="filter-tabs">
      <button class="filter-btn active" data-filter="all">All Events</button>
      <button class="filter-btn" data-filter="tournament">Tournaments</button>
      <button class="filter-btn" data-filter="practice">Practice</button>
      <button class="filter-btn" data-filter="scrims">Scrims</button>
    </div>

    <!-- Events List -->
    <div class="events-list">
      <!-- Event 1 - Tournament -->
      <div class="event-card" data-type="tournament" onclick="openEvent('cyber-showdown')">
        <div class="date-box">
          <div class="date-day">26</div>
          <div class="date-month">Nov</div>
          <div class="date-time">6:00 PM</div>
        </div>
        <div class="event-content">
          <span class="event-type tournament">Tournament</span>
          <h2 class="event-title">Cyber Showdown Finals</h2>
          <div class="event-meta">
            <span class="meta-tag">Online</span>
            <span class="meta-tag">Full Squad</span>
            <span class="meta-tag">Prize Pool: $5000</span>
          </div>
          <p class="event-description">
            Championship finals. Last chance to qualify for regional pro league. Team warmup starts 30 minutes before.
          </p>
          <div class="event-actions">
            <button class="btn btn-primary" onclick="registerEvent(event, 'cyber-showdown')">Register Now</button>
            <button class="btn btn-secondary" onclick="viewDetails(event, 'cyber-showdown')">View Details</button>
          </div>
        </div>
      </div>

      <!-- Event 2 - Practice -->
      <div class="event-card" data-type="practice" onclick="openEvent('aim-training')">
        <div class="date-box">
          <div class="date-day">24</div>
          <div class="date-month">Nov</div>
          <div class="date-time">8:00 PM</div>
        </div>
        <div class="event-content">
          <span class="event-type practice">Practice</span>
          <h2 class="event-title">Aim Training Session</h2>
          <div class="event-meta">
            <span class="meta-tag">Training Server</span>
            <span class="meta-tag">All Players</span>
            <span class="meta-tag">2 Hours</span>
          </div>
          <p class="event-description">
            Focus on accuracy and reaction time drills. Practice new meta strategies and map callouts.
          </p>
          <div class="event-actions">
            <button class="btn btn-primary" onclick="registerEvent(event, 'aim-training')">Join Session</button>
            <button class="btn btn-secondary" onclick="viewDetails(event, 'aim-training')">View Details</button>
          </div>
        </div>
      </div>

      <!-- Event 3 - Scrims -->
      <div class="event-card" data-type="scrims" onclick="openEvent('team-scrims')">
        <div class="date-box">
          <div class="date-day">27</div>
          <div class="date-month">Nov</div>
          <div class="date-time">7:00 PM</div>
        </div>
        <div class="event-content">
          <span class="event-type scrims">Scrims</span>
          <h2 class="event-title">Team Scrimmage Night</h2>
          <div class="event-meta">
            <span class="meta-tag">Private Server</span>
            <span class="meta-tag">5v5</span>
            <span class="meta-tag">Best of 3</span>
          </div>
          <p class="event-description">
            Competitive scrimmage with top regional teams. Test new strategies in tournament format.
          </p>
          <div class="event-actions">
            <button class="btn btn-primary" onclick="registerEvent(event, 'team-scrims')">Register Team</button>
            <button class="btn btn-secondary" onclick="viewDetails(event, 'team-scrims')">View Details</button>
          </div>
        </div>
      </div>

      <!-- Event 4 - Tournament -->
      <div class="event-card" data-type="tournament" onclick="openEvent('winter-championship')">
        <div class="date-box">
          <div class="date-day">30</div>
          <div class="date-month">Nov</div>
          <div class="date-time">5:00 PM</div>
        </div>
        <div class="event-content">
          <span class="event-type tournament">Tournament</span>
          <h2 class="event-title">Winter Championship</h2>
          <div class="event-meta">
            <span class="meta-tag">Online/LAN</span>
            <span class="meta-tag">Full Squad</span>
            <span class="meta-tag">Prize Pool: $10000</span>
          </div>
          <p class="event-description">
            Season-ending championship event. Top 16 teams compete for glory and massive prize pool. Streaming live.
          </p>
          <div class="event-actions">
            <button class="btn btn-primary" onclick="registerEvent(event, 'winter-championship')">Register Now</button>
            <button class="btn btn-secondary" onclick="viewDetails(event, 'winter-championship')">View Details</button>
          </div>
        </div>
      </div>

      <!-- Event 5 - Practice -->
      <div class="event-card" data-type="practice" onclick="openEvent('strategy-workshop')">
        <div class="date-box">
          <div class="date-day">28</div>
          <div class="date-month">Nov</div>
          <div class="date-time">9:00 PM</div>
        </div>
        <div class="event-content">
          <span class="event-type practice">Practice</span>
          <h2 class="event-title">Strategy Workshop</h2>
          <div class="event-meta">
            <span class="meta-tag">Discord + Game</span>
            <span class="meta-tag">All Levels</span>
            <span class="meta-tag">3 Hours</span>
          </div>
          <p class="event-description">
            Learn advanced tactics from pro players. Map strategies, positioning, and team coordination workshop.
          </p>
          <div class="event-actions">
            <button class="btn btn-primary" onclick="registerEvent(event, 'strategy-workshop')">Join Workshop</button>
            <button class="btn btn-secondary" onclick="viewDetails(event, 'strategy-workshop')">View Details</button>
          </div>
        </div>
      </div>
    </div>
  </div>

  <script>
    // Filter functionality
    const filterBtns = document.querySelectorAll('.filter-btn');
    const eventCards = document.querySelectorAll('.event-card');

    filterBtns.forEach(btn => {
      btn.addEventListener('click', () => {
        // Remove active class from all buttons
        filterBtns.forEach(b => b.classList.remove('active'));

        // Add active class to clicked button
        btn.classList.add('active');

        const filter = btn.dataset.filter;

        // Filter events
        eventCards.forEach(card => {
          if (filter === 'all' || card.dataset.type === filter) {
            card.classList.remove('hidden');
          } else {
            card.classList.add('hidden');
          }
        });
      });
    });

    // Open event (card click)
    function openEvent(eventId) {
      console.log('Opening event:', eventId);
      // You can redirect to event details page or open modal
      // window.location.href = `event-details.jsp?id=${eventId}`;
      alert(`Opening event: ${eventId}\n\nIn production, this would navigate to the event details page.`);
    }

    // Register for event
    function registerEvent(e, eventId) {
      e.stopPropagation(); // Prevent card click
      console.log('Registering for event:', eventId);
      // Handle registration logic
      alert(`Registration initiated for: ${eventId}\n\nIn production, this would open the registration form.`);
    }

    // View event details
    function viewDetails(e, eventId) {
      e.stopPropagation(); // Prevent card click
      console.log('Viewing details for:', eventId);
      // Handle view details logic
      alert(`Viewing details for: ${eventId}\n\nIn production, this would show detailed event information.`);
    }
  </script>
</body>
</html>