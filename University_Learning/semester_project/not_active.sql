
SELECT *
FROM `Buses`
WHERE status <> 'Active';

SELECT *
FROM `Buses`
WHERE status <> 'Inactive' AND status <> 'Maintenance';

