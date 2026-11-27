employee(mike).
employee(mary).
employee(martha).
employee(john).
employee(josh).
employee(julia).
employee(jack).

department(production).
department(sales).
department(marketing).
department(accounting).

in_department(mike, production).
in_department(mary, production).
in_department(john, sales).
in_department(josh, sales).
in_department(julia, marketing).
in_department(jack, marketing).

project(proj1).
project(proj2).
project(proj3).

assigned(mary, proj1).
assigned(martha, proj1).
assigned(martha, proj2).
assigned(josh, proj2).
assigned(julia, proj2).
assigned(jack, proj3).

same_department(E1, E2) :- in_department(E1, D), in_department(E2, D).
same_project(E1, E2) :- assigned(E1, P), assigned(E2, P).
department_has_employees_on_projects(D) :- in_department(E, D), assigned(E, _).
department_has_employees(D) :- in_department(_, D).
