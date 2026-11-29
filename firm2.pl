status(proj1, completed).
status(proj2, completed).
status(proj3, ongoing).

department_head(mike, marketing).

has_unassigned_employee(D) :- in_department(E, D), \+ assigned(E, _).
busy(D) :- department_has_employees(D), \+ has_unassigned_employee(D).
