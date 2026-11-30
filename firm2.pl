status(proj1, completed).
status(proj2, completed).
status(proj3, ongoing).

department_head(mike, marketing).

% checks if department has an employee without a project
has_unassigned_employee(D) :- in_department(E, D), \+ assigned(E, _).

% Checks if all employees in a department have projects
busy(D) :- department_has_employees(D), \+ has_unassigned_employee(D).

% Checks if an employee has an ongoing project
has_ongoing_projects(E) :- assigned(E, P), status(P, ongoing).

% Checks if an employee's assigned projects are all completed
efficient(E) :- assigned(E, _), \+ has_ongoing_projects(E).