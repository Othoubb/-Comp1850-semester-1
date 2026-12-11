-- W1
SELECT membership, COUNT(*), ROUND(SUM(cost), 2)
FROM trips
JOIN members
    ON trips.member_id = members.member_id
GROUP BY membership
ORDER BY COUNT(*) DESC;
-- W2
SELECT members.first_name, members.last_name, COUNT(*) AS trip_count
FROM trips
JOIN members ON trips.member_id = members.member_id
GROUP BY members.member_id, members.first_name, members.last_name
HAVING COUNT(*) > 10
ORDER BY trip_count DESC, members.last_name ASC;
-- W3
SELECT trips.trip_id, members.last_name, stations.name, trips.duration_mins
FROM trips
JOIN members ON trips.member_id = members.member_id
JOIN stations ON trips.start_station = stations.station_id
WHERE trips.duration_mins > 60
ORDER BY trips.duration_mins DESC;
-- W4
SELECT stations.name, COUNT(*) AS trip_count
FROM trips
JOIN stations ON trips.start_station = stations.station_id
WHERE trips.start_time LIKE '2026-11%'
GROUP BY stations.station_id, stations.name
HAVING COUNT(*) > 5
ORDER BY trip_count DESC, stations.name ASC;
-- W5
SELECT members.last_name, ROUND(SUM(trips.cost), 2) AS total_spent
FROM trips
JOIN members ON trips.member_id = members.member_id
JOIN bikes ON trips.bike_id = bikes.bike_id
WHERE LOWER(bikes.bike_type) = 'electric'
GROUP BY members.member_id, members.last_name
HAVING SUM(trips.cost) > 50
ORDER BY SUM(trips.cost) DESC;