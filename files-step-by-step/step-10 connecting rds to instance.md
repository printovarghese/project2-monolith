Connecting to RDS MySQL from Bastion Host

To connect to RDS, you must SSH into the bastion host, then use the MySQL client to reach the DB inside private subnets.

1️⃣ Install MySQL Client (Ubuntu EC2 – Bastion Host)

Run on the bastion instance:

sudo apt update
sudo apt install mysql-client -y


Verify installation:

mysql --version

2️⃣ Connect to RDS

Use the following command from the bastion host:

mysql -h <your-rds-endpoint> -u admin -p


Example:

mysql -h mysql-db.cj0uiymewtu7.ap-south-1.rds.amazonaws.com -u admin -p


Enter your RDS password.

If successful, you will see:
Welcome to the MySQL monitor...
mysql>


Now you are inside MySQL 🎉

3️⃣ List All Databases

Inside MySQL:

SHOW DATABASES;

4️⃣ Select Your Database

If your DB is named appdb:

USE appdb;


Output:

Database changed

5️⃣ Create a Sample Table
CREATE TABLE users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(50),
  email VARCHAR(100)
);

6️⃣ Insert Sample Data
INSERT INTO users (name, email)
VALUES ('Anand', 'anand@example.com'),
       ('Printo', 'printo@example.com');

7️⃣ Read / Verify Data
SELECT * FROM users;


Expected output:

+----+--------+-----------------------+
| id | name   | email                 |
+----+--------+-----------------------+
| 1  | Anand  | anand@example.com     |
| 2  | Printo | printo@example.com    |
+----+--------+-----------------------+

8️⃣ Exit MySQL
EXIT;