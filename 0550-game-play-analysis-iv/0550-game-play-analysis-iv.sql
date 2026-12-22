SELECT
    ROUND(
        COUNT(DISTINCT a.player_id) /
        (SELECT COUNT(DISTINCT player_id) FROM Activity),
        2
    ) AS fraction
FROM Activity AS a
JOIN (
    SELECT
        player_id,
        MIN(event_date) AS fl
    FROM Activity
    GROUP BY player_id
) AS b
ON a.player_id = b.player_id
AND a.event_date = DATE_ADD(b.fl, INTERVAL 1 DAY);