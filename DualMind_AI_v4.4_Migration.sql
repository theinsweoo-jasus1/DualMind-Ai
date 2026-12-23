-- DualMind AI v4.4 additive migration
-- Safe to run repeatedly. Existing users, chats, messages and memories are untouched.
CREATE TABLE IF NOT EXISTS conversation_flags (
  user_id INTEGER NOT NULL,
  conversation_id INTEGER NOT NULL,
  pinned INTEGER NOT NULL DEFAULT 0,
  updated_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (user_id, conversation_id),
  FOREIGN KEY (conversation_id) REFERENCES conversations(id) ON DELETE CASCADE
);

CREATE INDEX IF NOT EXISTS idx_conversation_flags_user_pinned
ON conversation_flags(user_id, pinned, conversation_id);

CREATE TABLE IF NOT EXISTS ai_usage (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  user_id INTEGER NOT NULL,
  conversation_id INTEGER,
  provider TEXT NOT NULL,
  success INTEGER NOT NULL DEFAULT 1,
  input_chars INTEGER NOT NULL DEFAULT 0,
  output_chars INTEGER NOT NULL DEFAULT 0,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_ai_usage_user_created
ON ai_usage(user_id, created_at);

CREATE INDEX IF NOT EXISTS idx_ai_usage_conversation
ON ai_usage(user_id, conversation_id);
