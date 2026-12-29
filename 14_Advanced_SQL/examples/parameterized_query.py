"""Parameterized query from Python.

Install:  pip install mysql-connector-python
Set the environment variables MYSQL_USER and MYSQL_PASSWORD before running.
"""
import os

import mysql.connector


def find_employee(connection, name):
    cursor = connection.cursor()
    # %s is a placeholder; the driver sends the value safely.
    cursor.execute(
        "SELECT employee_id, employee_name FROM employees WHERE employee_name = %s",
        (name,),
    )
    return cursor.fetchall()


def main():
    connection = mysql.connector.connect(
        host=os.getenv("MYSQL_HOST", "localhost"),
        user=os.environ["MYSQL_USER"],
        password=os.environ["MYSQL_PASSWORD"],
        database="sql_journey",
    )
    try:
        print(find_employee(connection, "Kamal Basha"))
        print(find_employee(connection, "x' OR '1'='1"))  # prints []
    finally:
        connection.close()


if __name__ == "__main__":
    main()
