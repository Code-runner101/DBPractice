WITH RECURSIVE subordinate_tree AS (
    SELECT
        e.EmployeeID AS manager_id,
        s.EmployeeID AS subordinate_id
    FROM Employees e
    JOIN Employees s
        ON s.ManagerID = e.EmployeeID

    UNION ALL

    SELECT
        st.manager_id,
        s.EmployeeID AS subordinate_id
    FROM subordinate_tree st
    JOIN Employees s
        ON s.ManagerID = st.subordinate_id
),
subordinate_count AS (
    SELECT
        manager_id AS EmployeeID,
        COUNT(subordinate_id) AS TotalSubordinates
    FROM subordinate_tree
    GROUP BY manager_id
),
project_agg AS (
    SELECT
        p.DepartmentID,
        STRING_AGG(p.ProjectName, ', ' ORDER BY p.ProjectName) AS ProjectNames
    FROM Projects p
    GROUP BY p.DepartmentID
),
task_agg AS (
    SELECT
        t.AssignedTo AS EmployeeID,
        STRING_AGG(t.TaskName, ', ' ORDER BY t.TaskID DESC) AS TaskNames
    FROM Tasks t
    GROUP BY t.AssignedTo
)
SELECT
    e.EmployeeID,
    e.Name AS EmployeeName,
    e.ManagerID,
    d.DepartmentName,
    r.RoleName,
    pa.ProjectNames,
    ta.TaskNames,
    sc.TotalSubordinates
FROM Employees e
JOIN Roles r
    ON e.RoleID = r.RoleID
JOIN Departments d
    ON e.DepartmentID = d.DepartmentID
LEFT JOIN project_agg pa
    ON e.DepartmentID = pa.DepartmentID
LEFT JOIN task_agg ta
    ON e.EmployeeID = ta.EmployeeID
JOIN subordinate_count sc
    ON e.EmployeeID = sc.EmployeeID
WHERE r.RoleName = 'Менеджер'
  AND sc.TotalSubordinates > 0
ORDER BY
    e.EmployeeID;