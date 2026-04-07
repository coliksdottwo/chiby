import mysql.connector

def database_connection():
  return mysql.connector.connect(
    host='localhost',
    user='root',
    password='',
    database='chiby'
  )