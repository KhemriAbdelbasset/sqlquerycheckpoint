create table employee (
		Num_E int primary key,
		Name varchar (255),
		position varchar (255),
		salary decimal (10,2),

		)

create table department (
		Num_S int primary key,
		label varchar(255),
		manager_name varchar(255),
		)

create table project (
		num_p int primary key,
		title varchar(255),
		startDate date,
		endDate date, 
		)


create table employee_project (
    Employee_num_e INT,
    Project_num_p INT,
    Role VARCHAR(255),
    PRIMARY KEY (Employee_Num_E, Project_Num_P), -- composite key
    FOREIGN KEY (Employee_Num_E) REFERENCES Employee(Num_E),
    FOREIGN KEY (Project_Num_P) REFERENCES Project(Num_P)
);





alter table employee add department_num_s int;

ALTER TABLE Employee
ADD CONSTRAINT fk_employee_department
FOREIGN KEY (Department_Num_S)
REFERENCES Department(Num_S);

ALTER TABLE Project ADD Department_Num_S INT;

ALTER TABLE Project
ADD CONSTRAINT fk_project_department
FOREIGN KEY (Department_Num_S)
REFERENCES Department(Num_S);



