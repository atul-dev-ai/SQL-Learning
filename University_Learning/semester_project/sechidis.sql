
SELECT *
FROM `Drivers`
WHERE salary = (
    SELECT DISTINCT salary
    FROM `Drivers`
    ORDER BY salary DESC
    LIMIT 1 OFFSET 1
)

