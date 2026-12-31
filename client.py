"""Little Lemon database client. Credentials are read from environment variables."""
import os
import mysql.connector

def connect():
    return mysql.connector.connect(host=os.getenv('MYSQL_HOST','127.0.0.1'),
        port=int(os.getenv('MYSQL_PORT','3306')),user=os.environ['MYSQL_USER'],
        password=os.environ['MYSQL_PASSWORD'],database='LittleLemonCapstone')

def call(connection, procedure, args=()):
    allowed={'GetMaxQuantity','ManageBooking','AddBooking','UpdateBooking','CancelBooking'}
    if procedure not in allowed:
        raise ValueError('Unknown procedure')
    cursor=connection.cursor()
    try:
        cursor.callproc(procedure,args)
        return [result.fetchall() for result in cursor.stored_results()]
    finally:
        cursor.close()

def customers_over(connection, amount=60):
    cursor=connection.cursor()
    try:
        cursor.execute('SELECT FullName, TotalCost FROM CustomerOrders WHERE TotalCost > %s ORDER BY TotalCost DESC',(amount,))
        return cursor.fetchall()
    finally:
        cursor.close()

if __name__=='__main__':
    connection=connect()
    try:
        print(call(connection,'GetMaxQuantity'))
        print(customers_over(connection))
    finally:
        connection.close()
