-- Find a file stuck between stages
-- Run each statement separately in a fresh development database.

CREATE TABLE unishop.jobs (id TEXT PRIMARY KEY, uploaded BIGINT, encoded BIGINT, released BIGINT);

INSERT INTO unishop.jobs VALUES ('A', 1, 1, 1), ('B', 1, 0, 0), ('C', 1, 0, 1), ('D', 1, 1, 0);

SELECT id
FROM unishop.jobs
WHERE uploaded = 1
AND encoded = 0
ORDER BY id;

SELECT id
FROM unishop.jobs
WHERE released = 1
AND encoded = 0;
