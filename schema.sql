CREATE TABLE IF NOT EXISTS trips (trip_id TEXT PRIMARY KEY,driver_id TEXT NOT NULL,vehicle_id TEXT,started_at TEXT,ended_at TEXT,origin TEXT,destination TEXT,distance_km REAL,duration_sec INTEGER,avg_speed_kmh REAL,max_speed_kmh REAL,summary_json TEXT NOT NULL);
CREATE INDEX IF NOT EXISTS idx_trips_driver ON trips(driver_id,started_at DESC);
CREATE TABLE IF NOT EXISTS points (id INTEGER PRIMARY KEY AUTOINCREMENT,trip_id TEXT NOT NULL,seq INTEGER,lat REAL NOT NULL,lon REAL NOT NULL,time TEXT,speed_kmh REAL,bearing REAL,accuracy REAL);
CREATE INDEX IF NOT EXISTS idx_points_trip ON points(trip_id,seq);
CREATE TABLE IF NOT EXISTS events (id INTEGER PRIMARY KEY AUTOINCREMENT,trip_id TEXT NOT NULL,type TEXT,icon TEXT,detail TEXT,lat REAL,lon REAL,time TEXT,speed_kmh REAL);
CREATE INDEX IF NOT EXISTS idx_events_trip ON events(trip_id);
