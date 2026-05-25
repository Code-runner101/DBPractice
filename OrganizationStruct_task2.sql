WITH RECURSIVE employee_hierarchy AS (
    SELECT
        e.EmployeeID,
        e.Name,
        e.ManagerID,
        e.DepartmentID,
        e.RoleID
    FROM Employees e
    WHERE e.EmployeeID = 1

    UNION ALL

    SELECT
        e.EmployeeID,
        e.Name,
        e.ManagerID,
        e.DepartmentID,
        e.RoleID
    FROM Employees e
    JOIN employee_hierarchy eh
        ON e.ManagerID = eh.EmployeeID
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
        STRING_AGG(t.TaskName, ', ' ORDER BY t.TaskID DESC) AS TaskNames,
        COUNT(t.TaskID) AS TotalTasks
    FROM Tasks t
    GROUP BY t.AssignedTo
),
subordinate_agg AS (
    SELECT
        e.ManagerID AS EmployeeID,
        COUNT(e.EmployeeID) AS TotalSubordinates
    FROM Employees e
    GROUP BY e.ManagerID
)
SELECT
    eh.EmployeeID,
    eh.Name AS EmployeeName,
    eh.ManagerID,
    d.DepartmentName,
    r.RoleName,
    pa.ProjectNames,
    ta.TaskNames,
    COALESCE(ta.TotalTasks, 0) AS TotalTasks,
    COALESCE(sa.TotalSubordinates, 0) AS TotalSubordinates
FROM employee_hierarchy eh
JOIN Departments d
    ON eh.DepartmentID = d.DepartmentID
JOIN Roles r
    ON eh.RoleID = r.RoleID
LEFT JOIN project_agg pa
    ON eh.DepartmentID = pa.DepartmentID
LEFT JOIN task_agg ta
    ON eh.EmployeeID = ta.EmployeeID
LEFT JOIN subordinate_agg sa
    ON eh.EmployeeID = sa.EmployeeID
ORDER BY
    eh.Name;