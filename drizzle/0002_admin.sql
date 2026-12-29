ALTER TABLE stations ADD COLUMN ip TEXT;
--> statement-breakpoint
ALTER TABLE transmissions ADD COLUMN ip TEXT;
--> statement-breakpoint
CREATE TABLE IF NOT EXISTS bans (
 id INTEGER PRIMARY KEY AUTOINCREMENT,
 type TEXT NOT NULL CHECK(type IN ('callsign','ip')),
 value TEXT NOT NULL,
 reason TEXT NOT NULL DEFAULT '',
 created_at INTEGER NOT NULL,
 active INTEGER NOT NULL DEFAULT 1
);
--> statement-breakpoint
CREATE INDEX IF NOT EXISTS bans_lookup ON bans(type,value,active);
--> statement-breakpoint
CREATE TABLE IF NOT EXISTS ban_logs (
 id INTEGER PRIMARY KEY AUTOINCREMENT,
 action TEXT NOT NULL,
 type TEXT NOT NULL,
 value TEXT NOT NULL,
 reason TEXT NOT NULL DEFAULT '',
 created_at INTEGER NOT NULL
);
