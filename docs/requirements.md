# Company Database — Requirements

This document transcribes the requirements shown in the supplied project brief.

1. The company has a number of employees. Each employee has an SSN, Birth Date, Gender, and Name, which is represented as Fname and Lname.
2. The company has a set of departments. Each department has the attributes DName, DNUM (unique), and Locations.
3. Employees work on several projects. Each project has Pname, PNumber as an identifier, Location, and City.
4. Each employee may have a set of dependents. Each dependent has Dependent Name (unique), Gender, and Birth Date. If the employee leaves the company, there is no need to store that employee's dependents' information.
5. For each department, there is always one employee assigned to manage that department, and each manager has a Hire Date.
6. A department may have employees, but an employee must work in only one department.
7. Each department may have a set of projects, and each project must be assigned to one department.
8. Employees work on several projects, each project has several employees, and each employee has a number of working hours in each project.
9. Each employee has a supervisor.

## Notes

- The wording above follows the supplied brief. Minor punctuation and capitalization have been normalized for readability.
- The brief does not explicitly define data types, nullability beyond the participation statements, or SQL dialect.
- The ERD represents `Dependent` as a weak entity identified through its owning employee and `Dependent Name`.
