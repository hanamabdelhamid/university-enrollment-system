
SELECT
    c.CourseID,
    c.Title AS Course_Name,
    c.Department,
    c.Capacity,
    COUNT(
        CASE
            WHEN e.Status = 'ENROLLED' THEN 1
        END
    ) AS Current_Enrolled,
    c.Capacity - COUNT(
        CASE
            WHEN e.Status = 'ENROLLED' THEN 1
        END
    ) AS Remaining_Seats

FROM COURSES c

LEFT JOIN ENROLLMENTS e
    ON c.CourseID = e.CourseID

GROUP BY
    c.CourseID,
    c.Title,
    c.Department,
    c.Capacity

ORDER BY c.CourseID;