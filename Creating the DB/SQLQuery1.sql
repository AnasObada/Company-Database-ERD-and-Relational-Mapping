create table Employee (
ssn int primary key ,
BD date ,
gender varchar(1) ,--M or F
fname varchar(20),
lname varchar(20),
DepartmentID int ,
--foreign key(DepartmentID) references Department(DID),
Supervisor_ssn int ,
--foreign key(Supervisor_ssn) references Employee(ssn)

)

create table Department (
DID int primary key ,
dname varchar(15),
DepartmentManager int ,
--foreign key(DepartmentManager) references Employee(ssn),
hiredate date 
)

create table locations(
DepartmentID int ,
--foreign key(DepartmentID) references Department(DID),
loc varchar(50),
primary key (loc,DepartmentID)
)

create table Project(
PID int primary key ,
pname varchar(35),
loc varchar(40),
city varchar(15),
DepartmentID int ,
--foreign key(DepartmentID) references Department(DID)
)

create table Work (
Emp_ID int ,
--foreign key(Emp_ID) references Employee(ssn)
Proj_ID int ,
--foreign key(Proj_ID) references Project(PID)
primary key (Emp_ID , Proj_ID),
nohours int  
)

create table Dependents (
Dname varchar(20),
ssn int ,
--foreign key (ssn) references Employee(ssn)
primary key (Dname , ssn)
)


--in Empolyee table
--foreign key(DepartmentID) references Department(DID),
--foreign key(Supervisor_ssn) references Employee(ssn)
alter table Employee 
	add 
		constraint fk_emp_dep 
		foreign key(DepartmentID) references Department(DID),
		constraint fk_emp_supervisor
		foreign key(Supervisor_ssn) references Employee(ssn)	

--in Department table 
--foreign key(DepartmentManager) references Employee(ssn),
alter table Department
	add
		constraint fk_dep_emp
		foreign key(DepartmentManager) references Employee(ssn)
--in locations table
--foreign key(DepartmentID) references Department(DID),
alter table locations 
	add
		constraint fk_loc_dep
		foreign key(DepartmentID) references Department(DID)

--in Project table 
--foreign key(DepartmentID) references Department(DID)
alter table Project 
	add
		constraint fk_proj_dep
		foreign key(DepartmentID) references Department(DID)
--in Work 
--foreign key(Emp_ID) references Employee(ssn)
--foreign key(Proj_ID) references Project(PID)
alter table Work 
	add 
		constraint fk_work_emp
		foreign key(Emp_ID) references Employee(ssn),
		constraint fk_work_proj
		foreign key(Proj_ID) references Project(PID)
--in Dependents tabel 
--foreign key (ssn) references Employee(ssn)
alter table Dependents 
	add		
		constraint fk_deps_emp
		foreign key (ssn) references Employee(ssn)
