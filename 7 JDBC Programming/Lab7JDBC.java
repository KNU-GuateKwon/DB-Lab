/**************************************************
 * Copyright (c) 2025 KNU DACS Lab. To Present
 * All rights reserved. 
 **************************************************/
package labs7; // package name 

import java.sql.*; // import JDBC package

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.ArrayList;
import java.util.List;
import java.util.Scanner;

/**
 * Sample Code for JDBC Practice
 * @author yksuh
 */
public class Lab7JDBC {
	public static final String URL = "jdbc:oracle:thin:@localhost:1521:orcl";
	public static final String USER_COMPANY ="company";
	public static final String USER_PASSWD ="comp322";
	public static final String EMPLOYEE_TABLE = "EMPLOYEE";
	public static final String DEPARTMENT_TABLE = "DEPARTMENT";
	public static final String DEPENDENT_TABLE = "DEPENDENT";
	public static final String WORKS_ON_TABLE = "WORKS_ON";
	public static final String DEPT_LOCATIONS_TABLE = "DEPT_LOCATIONS";
	public static final String PROJECT_TABLE = "PROJECT";

	
	public static void main(String[] args) {
		Connection conn = null; // Connection object
		Statement stmt = null;	// Statement object
		
		// JDBC driver load for Oracle DBMS
		try {
			Class.forName("oracle.jdbc.driver.OracleDriver");
			//System.out.println("Success!");
		} catch(ClassNotFoundException e) {
			System.err.println("error = " + e.getMessage());
			System.exit(1);
		}
		
		// driver manager connection
		try {
			conn = DriverManager.getConnection(URL, USER_COMPANY, USER_PASSWD);
			//System.out.println("Connected");
			
			conn.setAutoCommit(false);
			stmt = conn.createStatement();
		} catch(SQLException ex) {
			ex.printStackTrace();
			System.err.println("Cannot get a connection: " + ex.getLocalizedMessage());
			System.err.println("Cannot get a connection: " + ex.getMessage());
			System.exit(1);
		}
		
		doTask1(conn, stmt);
		
		System.out.println();
		
		
		doTask2(conn, stmt);
		
		
		// Release database resources.
		try {
			// Close the Statement object.
			stmt.close(); 
			// Close the Connection object.
			conn.close();
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		

	}
	
	public static void doTask1(Connection conn, Statement stmt) {
		// Fill out your code.
		String sql = "";
		
		// create table
		try {
			int res = 0;
		
			 try {
				sql = "DROP TABLE " + EMPLOYEE_TABLE + " CASCADE CONSTRAINT";
			 	res = stmt.executeUpdate(sql);
			 	sql = "DROP TABLE " + DEPARTMENT_TABLE + " CASCADE CONSTRAINT";
			 	res = stmt.executeUpdate(sql);
			 	sql = "DROP TABLE " + WORKS_ON_TABLE + " CASCADE CONSTRAINT";
			 	res = stmt.executeUpdate(sql);
			 	sql = "DROP TABLE " + DEPENDENT_TABLE + " CASCADE CONSTRAINT";
			 	res = stmt.executeUpdate(sql);
			 	sql = "DROP TABLE " + DEPT_LOCATIONS_TABLE + " CASCADE CONSTRAINT";
			 	res = stmt.executeUpdate(sql);
			 	sql = "DROP TABLE " + PROJECT_TABLE + " CASCADE CONSTRAINT";
			 	res = stmt.executeUpdate(sql);
			 	
			 } catch(Exception ex) {
			 	// in most cases, you'll see "table or view does not exist"
			 	System.out.println(ex.getMessage());
			 }
			 if (res == 0)
			 	//System.out.println("Tables was successfully dropped.");			
			
			sql = "CREATE TABLE " + EMPLOYEE_TABLE 
					+ "   (Fname VARCHAR(15) not null,\r\n"
					+ "    Minit char,\r\n"
					+ "    Lname varchar(15),\r\n"
					+ "    Ssn CHAR(9) not null,\r\n"
					+ "    Bdate DATE,\r\n"
					+ "    Address varchar(30),\r\n"
					+ "    Sex char,\r\n"
					+ "    Salary number(10, 2),\r\n"
					+ "    Super_ssn CHAR(9),\r\n"
					+ "    Dno NUMBER DEFAULT 1,\r\n"
					+ "    PRIMARY KEY (Ssn))";
			res = stmt.executeUpdate(sql);
			if (res == 0) {
				//System.out.println("EMPLOYEE Tables was successfully created.");
			}
			
			sql = "CREATE TABLE " + DEPARTMENT_TABLE
					+ "   (Dname varchar(30) not null,\r\n"
					+ "    Dnumber number not null,\r\n"
					+ "    Mgr_ssn char(9),\r\n"
					+ "    Mgr_start_date DATE,\r\n"
					+ "    primary key (Dnumber))";
			res = stmt.executeUpdate(sql);
			if (res == 0) {
				//System.out.println("DEPARTMENT Tables was successfully created.");
			}
			
			sql = "CREATE TABLE " + WORKS_ON_TABLE
					+ "   (Essn char(9) not null,\r\n"
					+ "    Pno NUMBER not null,\r\n"
					+ "    Hours NUMBER(5, 1),\r\n"
					+ "    primary key(Essn, Pno))";
			res = stmt.executeUpdate(sql);
			if (res == 0) {
				//System.out.println("WORKS_ON Tables was successfully created.");
			}
			
			sql = "CREATE TABLE " + DEPT_LOCATIONS_TABLE
					+ "   (Dnumber number not null,\r\n"
					+ "    Dlocation varchar(15) not null,\r\n"
					+ "    primary key (Dnumber, Dlocation))";
			res = stmt.executeUpdate(sql);
			if (res == 0) {
				//System.out.println("DEPT_LOCATIONS Tables was successfully created.");
			}
			
			sql = "CREATE TABLE " + DEPENDENT_TABLE
					+ "   (Essn char(9) not null,\r\n"
					+ "    Dependent_name varchar(15) not null,\r\n"
					+ "    Sex char,\r\n"
					+ "    Bdate Date,\r\n"
					+ "    Relationship char(10),\r\n"
					+ "    Primary key (Essn, Dependent_name))";
			res = stmt.executeUpdate(sql);
			if (res == 0) {
				//System.out.println("DEPENDENT Tables was successfully created.");
			}
			
			sql = "CREATE TABLE " + PROJECT_TABLE
					+ "   (Pname varchar(15) not null,\r\n"
					+ "    Pnumber number not null,\r\n"
					+ "    Plocation varchar(15),\r\n"
					+ "    Dnum number,\r\n"
					+ "    primary key (Pnumber))";
			res = stmt.executeUpdate(sql);
			if (res == 0) {
				//System.out.println("PROJECT Tables was successfully created.");
			}
			
			sql = "ALTER TABLE " + EMPLOYEE_TABLE + " ADD FOREIGN KEY (Dno) "
					+ "REFERENCES " + DEPARTMENT_TABLE + " (Dnumber) ON DELETE CASCADE";
			res = stmt.executeUpdate(sql);
			if (res == 0) {
				//System.out.println("EMPLOYEE Table was successfully altered.");
			}
			
			sql = "ALTER TABLE " + EMPLOYEE_TABLE + " ADD FOREIGN KEY (Super_ssn) "
					+ "REFERENCES " + EMPLOYEE_TABLE + " (Ssn) ON DELETE SET NULL";
			res = stmt.executeUpdate(sql);
			if (res == 0) {
				//System.out.println("EMPLOYEE Table was successfully altered.");
			}
			
			sql = "ALTER TABLE " + DEPARTMENT_TABLE + " ADD FOREIGN KEY (Mgr_ssn) "
					+ "REFERENCES " + EMPLOYEE_TABLE + " (Ssn) ON DELETE CASCADE";
			res = stmt.executeUpdate(sql);
			if (res == 0) {
				//System.out.println("DEPARTMENT Table was successfully altered.");
			}
			
			sql = "ALTER TABLE " + WORKS_ON_TABLE + " ADD FOREIGN KEY (Essn) "
					+ "REFERENCES " + EMPLOYEE_TABLE + " (Ssn) ON DELETE CASCADE";
			res = stmt.executeUpdate(sql);
			if (res == 0) {
				//System.out.println("WORKS_ON Table was successfully altered.");
			}
			
			sql = "ALTER TABLE " + WORKS_ON_TABLE + " ADD FOREIGN KEY (Pno) "
					+ "REFERENCES " + PROJECT_TABLE + " (Pnumber) ON DELETE CASCADE";
			res = stmt.executeUpdate(sql);
			if (res == 0) {
				//System.out.println("WORKS_ON Table was successfully altered.");
			}
			
			sql = "ALTER TABLE " + DEPT_LOCATIONS_TABLE + " ADD FOREIGN KEY (Dnumber) "
					+ "REFERENCES " + DEPARTMENT_TABLE + " (Dnumber) ON DELETE CASCADE";
			res = stmt.executeUpdate(sql);
			if (res == 0) {
				//System.out.println("DEPT_LOCATIONS Table was successfully altered.");
			}
			
			sql = "ALTER TABLE " + DEPENDENT_TABLE + " ADD FOREIGN KEY (Essn) "
					+ "REFERENCES " + EMPLOYEE_TABLE + " (Ssn) ON DELETE CASCADE";
			res = stmt.executeUpdate(sql);
			if (res == 0) {
				//System.out.println("DEPENDENT Table was successfully altered.");
			}
			
			sql = "ALTER TABLE " + PROJECT_TABLE + " ADD FOREIGN KEY (Dnum) "
					+ "REFERENCES " + DEPARTMENT_TABLE + " (Dnumber) ON DELETE CASCADE";
			res = stmt.executeUpdate(sql);
			if (res == 0) {
				//System.out.println("PROJECT Table was successfully altered.");
			}
			conn.commit();
			
		} catch(SQLException ex2) {
			System.err.println("sql error = " + ex2.getMessage());
			System.exit(1);
		}
		
		List<String[]> employee = new ArrayList<>();
		List<String[]> department = new ArrayList<>();
		List<String[]> works_on = new ArrayList<>();
		List<String[]> dept_locations = new ArrayList<>();
		List<String[]> dependent = new ArrayList<>();
		List<String[]> project = new ArrayList<>();
		
		List<String[]> employee_fk = new ArrayList<>();
		List<String[]> department_fk = new ArrayList<>();

		
		try {
		    File myObj = new File("src/labs7/company.txt");
	        Scanner myReader = new Scanner(myObj);
	        String table_name, insert_line;

	        while (myReader.hasNextLine()) {
	        	table_name = myReader.nextLine();
	            if (table_name.compareTo("$EMPLOYEE") == 0) {
	            	insert_line = myReader.nextLine();
	            	String[] attribute_val = insert_line.split("#");
	            	
	            	attribute_val[0] = "'" + attribute_val[0] + "'";
	            	attribute_val[1] = "'" + attribute_val[1] + "'";
	            	attribute_val[2] = "'" + attribute_val[2] + "'";
	            	attribute_val[3] = "'" + attribute_val[3] + "'";
	            	attribute_val[4] = "TO_DATE(" + "'" + attribute_val[4] + "'" + ", 'yyyy-mm-dd')";
	            	attribute_val[5] = "'" + attribute_val[5] + "'";
	            	attribute_val[6] = "'" + attribute_val[6] + "'";
	            	attribute_val[8] = "'" + attribute_val[8] + "'";
	            	
	            	employee.add(attribute_val);
	            	
	            } else if (table_name.compareTo("$DEPARTMENT") == 0) {
	            	insert_line = myReader.nextLine();
	            	String[] attribute_val = insert_line.split("#");
	            	
	            	attribute_val[0] = "'" + attribute_val[0] + "'";
	            	attribute_val[2] = "'" + attribute_val[2] + "'";
	            	attribute_val[3] = "TO_DATE(" + "'" + attribute_val[3] + "'" + ", 'yyyy-mm-dd')";
	            	
	            	department.add(attribute_val);
	            	
	            } else if (table_name.compareTo("$WORKS_ON") == 0) {
	            	insert_line = myReader.nextLine();
	            	String[] attribute_val = insert_line.split("#");
	            	
	            	attribute_val[0] = "'" + attribute_val[0] + "'";
	            	
	            	works_on.add(attribute_val);
	            	
	            } else if (table_name.compareTo("$DEPT_LOCATIONS") == 0) {
	            	insert_line = myReader.nextLine();
	            	String[] attribute_val = insert_line.split("#");
	            	
	            	attribute_val[1] = "'" + attribute_val[1] + "'";
	            	
	            	dept_locations.add(attribute_val);
	            	
	            } else if (table_name.compareTo("$DEPENDENT") == 0) {
	            	insert_line = myReader.nextLine();
	            	String[] attribute_val = insert_line.split("#");
	            	
	            	attribute_val[0] = "'" + attribute_val[0] + "'";
	            	attribute_val[1] = "'" + attribute_val[1] + "'";
	            	attribute_val[2] = "'" + attribute_val[2] + "'";
	            	attribute_val[3] = "TO_DATE(" + "'" + attribute_val[3] + "'" + ", 'yyyy-mm-dd')";
	            	attribute_val[4] = "'" + attribute_val[4] + "'";
	            	
	            	dependent.add(attribute_val);
	            	
	            } else if (table_name.compareTo("$PROJECT") == 0) {
	            	insert_line = myReader.nextLine();
	            	String[] attribute_val = insert_line.split("#");
	            	
	            	attribute_val[0] = "'" + attribute_val[0] + "'";
	            	attribute_val[2] = "'" + attribute_val[2] + "'";
	            	
	            	project.add(attribute_val);
	            	
	            }
	          }
			myReader.close();
			
			for (String[] row: employee) {
				String[] emp_fks = {row[row.length - 2], row[row.length - 1]};
				employee_fk.add(emp_fks);
				row[row.length - 2] = "NULL";
				row[row.length - 1] = "NULL";
			}
			for (String[] row: department) {
				String[] dept_fks = {row[2]};
				department_fk.add(dept_fks);
				row[2] = "NULL";
			}
		} catch(IOException e) {
			e.printStackTrace();
		}
				
		try {
			// EMPLOYEE TABLE 생성
			for (String[] row: employee) {
				sql = "INSERT INTO " + EMPLOYEE_TABLE + " VALUES (";
				for (String attribute: row) {
					sql += attribute + ",";
				}
				String newSql = sql.substring(0, sql.length() - 1) + ")";
				stmt.addBatch(newSql);
			}
			// DEPARTMENT TABLE 생성
			for (String[] row: department) {
				sql = "INSERT INTO " + DEPARTMENT_TABLE + " VALUES (";
				for (String attribute: row) {
					sql += attribute + ",";
				}
				String newSql = sql.substring(0, sql.length() - 1) + ")";
				stmt.addBatch(newSql);
			}
			
			// 제약 조건 때문에 처음에 null 값 넣은 것을 대비하여 제대로 된 값으로 다시 넣어주기
			for (int i = 0; i < employee.size(); i++) {
				String[] emp_fk = employee_fk.get(i);
				String[] emp = employee.get(i);
				
				// employee의 super_ssn 업데이트
				if (emp_fk[0].compareTo("'NULL'") != 0) {
					sql = "UPDATE " + EMPLOYEE_TABLE + " E SET E.super_ssn = " + emp_fk[0] + "WHERE E.ssn = " + emp[3];
					stmt.addBatch(sql);
				}
				
				// employee의 dno 업데이트
				sql = "UPDATE " + EMPLOYEE_TABLE + " E SET E.dno = " + emp_fk[1] + "WHERE E.ssn = " + emp[3];
				stmt.addBatch(sql);
			}
			for (int i = 0; i < department_fk.size(); i++) {
				String[] depa_fk = department_fk.get(i);
				String[] depa = department.get(i);
				
				// department의 mgr_ssn 업데이트
				sql = "UPDATE " + DEPARTMENT_TABLE + " D SET D.mgr_ssn = " + depa_fk[0] + "WHERE D.dnumber = " + depa[1];
				stmt.addBatch(sql);
			}
			// PROJECT TABLE 삽입
			for (String[] row: project) {
				sql = "INSERT INTO " + PROJECT_TABLE + " VALUES (";
				for (String attribute: row) {
					sql += attribute + ",";
				}
				String newSql = sql.substring(0, sql.length() - 1) + ")";
				stmt.addBatch(newSql);
			}
			// DEPT_LOCATIONS TABLE 삽입
			for (String[] row: dept_locations) {
				sql = "INSERT INTO " + DEPT_LOCATIONS_TABLE + " VALUES (";
				for (String attribute: row) {
					sql += attribute + ",";
				}
				String newSql = sql.substring(0, sql.length() - 1) + ")";
				stmt.addBatch(newSql);
			}
			// WORKS_ON_TABLE 삽입
			for (String[] row: works_on) {
				sql = "INSERT INTO " + WORKS_ON_TABLE + " VALUES (";
				for (String attribute: row) {
					sql += attribute + ",";
				}
				String newSql = sql.substring(0, sql.length() - 1) + ")";
				stmt.addBatch(newSql);
			}
			// DEPENDENT_TABLE 삽입
			for (String[] row: dependent) {
				sql = "INSERT INTO " + DEPENDENT_TABLE + " VALUES (";
				for (String attribute: row) {
					sql += attribute + ",";
				}
				String newSql = sql.substring(0, sql.length() - 1) + ")";
				stmt.addBatch(newSql);
			}
			
			int[] count = stmt.executeBatch();
			//System.out.println(count.length + " row inserted.");
			
			conn.commit();
		} catch(SQLException ex2) {
			System.err.println("sql error = " + ex2.getMessage());
			System.exit(1);
		}
		
	}
	
	public static void doTask2(Connection conn, Statement stmt) {
		
		ResultSet rs = null;
		try {
			// Q1: Complete your query.
			String sql = "SELECT\r\n"
					+ "    e.sex,\r\n"
					+ "    ROUND(MEDIAN(e.salary), 1) AS median_salary,\r\n"
					+ "    ROUND(STDDEV(e.salary), 1) AS stddev_salary\r\n"
					+ "FROM \r\n"
					+ "    employee e\r\n"
					+ "WHERE EXISTS (\r\n"
					+ "    SELECT 1\r\n"
					+ "    FROM dependent d\r\n"
					+ "    WHERE d.essn = e.ssn\r\n"
					+ "      AND d.relationship IN ('Son', 'Daughter')\r\n"
					+ ")\r\n"
					+ "GROUP BY \r\n"
					+ "    e.sex\r\n"
					+ "ORDER BY \r\n"
					+ "    e.sex DESC";
			
			rs = stmt.executeQuery(sql);
			System.out.println("<< query 1 result >>");
			System.out.println("Gender   | Med_Sal | Std_Sal ");
			System.out.println("-----------------------------");
			if (rs != null) {
				while(rs.next()) {
					String sex = rs.getString(1);
					float median_salary = rs.getFloat(2);
					float stddev_salary = rs.getFloat(3);
					
					System.out.println(sex + "     | " + median_salary + " | " + stddev_salary);
				}
			} else {
				System.out.println("rs is null; so there's no returned result.");
			}			
			System.out.println();
			
			// Q2: Complete your query.
			sql = "SELECT \r\n"
					+ "    e.Fname, \r\n"
					+ "    e.Lname, \r\n"
					+ "    e.Address, \r\n"
					+ "    es.Fname AS Supervisor_Fname, \r\n"
					+ "    es.Lname AS Supervisor_Lname\r\n"
					+ "FROM employee e\r\n"
					+ "JOIN employee es ON e.Super_ssn = es.Ssn\r\n"
					+ "WHERE NOT EXISTS (\r\n"
					+ "    SELECT p.Pnumber\r\n"
					+ "    FROM project p\r\n"
					+ "    WHERE p.Dnum = 4\r\n"
					+ "    MINUS\r\n"
					+ "    SELECT w.Pno\r\n"
					+ "    FROM works_on w\r\n"
					+ "    WHERE w.Essn = e.Ssn\r\n"
					+ ")\r\n"
					+ "ORDER BY e.Lname ASC";
			rs = stmt.executeQuery(sql);
			System.out.println("<< query 2 result >>");
			System.out.println("Fname   | Lname | E_Address 		| Super_Fname | Super_Lname |");
			System.out.println("-----------------------------------------------------------------------");
			if (rs != null) {
				while(rs.next()) {
					String fname = rs.getString(1);
					String lname = rs.getString(2);
					String address = rs.getString(3);
					String supervisor_fname = rs.getString(4);
					String supervisor_lname = rs.getString(5);
					
					System.out.println(fname + 
							" | " + lname + 
							" | " + address + 
							" | " + supervisor_fname + 
							" | " + supervisor_lname);
				}
			} else {
				System.out.println("rs is null; so there's no returned result.");
			}			
			System.out.println();
			
			// Q3: Complete your query.
			sql = "SELECT \r\n"
					+ "    d.Dname, \r\n"
					+ "    p.Pname, \r\n"
					+ "    e.Lname, \r\n"
					+ "    e.Fname, \r\n"
					+ "    round(e.Salary, 1)\r\n"
					+ "FROM department d\r\n"
					+ "FULL OUTER JOIN project p ON d.Dnumber = p.Dnum\r\n"
					+ "FULL OUTER JOIN employee e ON d.Dnumber = e.Dno\r\n"
					+ "WHERE p.Plocation = 'Stafford'\r\n"
					+ "ORDER BY d.Dname DESC, e.Salary ASC";		
			rs = stmt.executeQuery(sql);
			System.out.println("<< query 3 result >>");
			System.out.println("Dname   | Pname  | Lname  | Fname | Salary |");
			System.out.println("--------------------------------------------");
			
			if (rs != null) {
				while(rs.next()) {
					String dname = rs.getString(1);
					String pname = rs.getString(2);
					String lname = rs.getString(3);
					String fname = rs.getString(4);
					String salary = rs.getString(5);
					
					System.out.println(dname
							+ " | " + pname
							+ " | " + lname
							+ " | " + fname
							+ " | " + salary);
				}
			} else {
				System.out.println("rs is null; so there's no returned result.");
			}
			rs.close();
			
			System.out.println();
			
			rs.close();
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
	}
}
