WITH unique_tasks AS (
    SELECT DISTINCT task_id, task_name, start_time, end_time
    FROM task_schedule
    WHERE start_time IS NOT NULL AND end_time IS NOT NULL
),
events AS (
    SELECT start_time AS event_time, 1 AS type
    FROM unique_tasks
    UNION ALL
    SELECT end_time AS event_time, -1 AS type
    FROM unique_tasks
),
sorted_events AS (
    SELECT event_time, type,
           SUM(type) OVER (ORDER BY event_time, type DESC) AS concurrent_tasks
    FROM events
)
SELECT MAX(concurrent_tasks) AS minimum_cpus
FROM sorted_events;