# Company Database — ERD & Relational Mapping

A database-design exercise that translates a company database requirements brief into an Entity Relationship Diagram (ERD) and a relational schema.

## Project contents

- `docs/requirements.md` — readable transcription of the original requirements.
- `docs/requirements-source.webp` — supplied requirements snapshot.
- `Images/ERD.png` — ERD diagram.
- `Images/relational-schema.png` — relational schema derived from the ERD.
- `Creating the DB/SQLQuery1.sql` — SQL Server script that creates the tables and adds the foreign key constraints.
- `Creating the DB/Schema.png` — database diagram generated from the created tables.

## ERD overview

The design contains five entity types:

- **EMPLOYEE** — identified by `SSN`; has a composite `Name` (`Fname`, `Lname`).
- **DEPARTMENT** — identified by `DNUM`; has a multivalued `Locations` attribute.
- **PROJECT** — identified by `PNumber`.
- **DEPENDENT** — a weak entity owned by an employee; `Dependent Name` is its partial key.
- **Relationships** — employee/department assignment, department management, department/project assignment, employee/project work, dependent ownership, and employee supervision.

## Relational schema

```text
EMPLOYEE(
    SSN PK,
    BirthDate,
    Gender,
    Fname,
    Lname,
    DNUM FK -> DEPARTMENT.DNUM,
    SupervisorSSN FK -> EMPLOYEE.SSN
)

DEPARTMENT(
    DNUM PK,
    DName,
    ManagerSSN FK -> EMPLOYEE.SSN UNIQUE NOT NULL,
    ManagerHireDate
)

DEPARTMENT_LOCATION(
    DNUM FK -> DEPARTMENT.DNUM,
    Location,
    PK (DNUM, Location)
)

PROJECT(
    PNumber PK,
    PName,
    Location,
    City,
    DNUM FK -> DEPARTMENT.DNUM NOT NULL
)

WORKS_ON(
    SSN FK -> EMPLOYEE.SSN,
    PNumber FK -> PROJECT.PNumber,
    Hours,
    PK (SSN, PNumber)
)

DEPENDENT(
    SSN FK -> EMPLOYEE.SSN,
    DependentName,
    Gender,
    BirthDate,
    PK (SSN, DependentName)
)
```

## Mapping decisions

1. **EMPLOYEE — DEPARTMENT (works for, N:1):** `DNUM` is stored as a foreign key in `EMPLOYEE`. The employee must belong to one department; a department may have zero or more employees.
2. **EMPLOYEE — DEPARTMENT (manages, 1:1):** `ManagerSSN` and the relationship attribute `ManagerHireDate` are stored in `DEPARTMENT`. `UNIQUE NOT NULL` enforces one manager per department and prevents one employee from managing multiple departments in this mapping. The manager must reference an existing employee.
3. **DEPARTMENT — PROJECT (1:N):** `DNUM` is stored in `PROJECT` as a mandatory foreign key because every project must be assigned to one department.
4. **EMPLOYEE — PROJECT (M:N):** mapped to the associative relation `WORKS_ON`. Its composite primary key is `(SSN, PNumber)`, and `Hours` belongs to this relationship.
5. **EMPLOYEE — DEPENDENT (identifying 1:N):** `DEPENDENT` uses the composite primary key `(SSN, DependentName)`. The employee's SSN is both a foreign key and part of the dependent's primary key. This preserves the weak-entity ownership described in the ERD.
6. **DEPARTMENT — DEPARTMENT_LOCATION:** the multivalued department location attribute becomes a separate relation with a composite primary key.
7. **EMPLOYEE supervision (recursive 1:N):** `SupervisorSSN` is a self-referencing foreign key in `EMPLOYEE`.

## SQL implementation

The relational schema was implemented in SQL Server (T-SQL) in `Creating the DB/SQLQuery1.sql`.

The script runs in two steps:

1. **Create the tables** with their primary keys: `Employee`, `Department`, `locations`, `Project`, `Work`, and `Dependents`.
2. **Add the foreign keys with `ALTER TABLE`** after all tables exist. `Employee` and `Department` reference each other (works for / manages), and `Employee` references itself (supervision), so the constraints cannot be declared inline at creation time.

Table and column names in the script differ slightly from the schema above:

| Relational schema | SQL script |
|---|---|
| `DEPARTMENT_LOCATION` | `locations` |
| `WORKS_ON` | `Work` (`Hours` → `nohours`) |
| `DEPENDENT` | `Dependents` |
| `DNUM` / `PNumber` | `DID` / `PID` |
| `ManagerSSN` / `ManagerHireDate` | `DepartmentManager` / `hiredate` |

The generated diagram is available in `Creating the DB/Schema.png`.

## Participation and constraints

| Relationship | Cardinality | Participation represented by the brief/ERD |
|---|---:|---|
| Employee works for Department | N:1 | Employee: total; Department: partial |
| Employee manages Department | 1:1 | Department: total; Employee: partial |
| Department has Project | 1:N | Project: total; Department: partial |
| Employee works on Project | M:N | Project: total in the supplied ERD; Employee: partial |
| Employee has Dependent | 1:N identifying | Dependent: total; Employee: partial |
| Employee supervises Employee | 1:N recursive | Every employee is shown as having a supervisor |

## Important implementation notes

- The supplied brief says a dependent's information does not need to be retained when the employee leaves. The identifying foreign key in `DEPENDENT` supports this ownership. If implementing the deletion behavior in SQL, use `ON DELETE CASCADE` on `DEPENDENT.SSN`.
- The brief says every employee has a supervisor. A self-referencing `SupervisorSSN NOT NULL` follows that literal requirement, but a real company database commonly needs an exception for the top-level employee. The ERD/brief does not describe that exception.
- The ERD places `Hire Date` on the `Manage` relationship. It is named `ManagerHireDate` in the relational schema to make its meaning explicit.
- The brief does not state whether a department manager must also be an employee of that same department. If required, this needs an additional database constraint or trigger.
- The SQL script is a first implementation of the schema. It does not yet include `NOT NULL` / `UNIQUE` on the department manager, `ON DELETE CASCADE` on `Dependents.ssn`, or the `Gender` and `BirthDate` columns of the dependent. These are listed in the relational schema and can be added as a next step.
- The script targets SQL Server. The relational schema itself does not prescribe a DBMS or data types.

## Tools

- ERD: [Canva's ER Diagram maker](https://www.canva.com/graphs/er-diagrams/).
- Database: SQL Server.

## Author

[Anas Obada — LinkedIn](https://www.linkedin.com/in/anas-obada-649b062ba/)