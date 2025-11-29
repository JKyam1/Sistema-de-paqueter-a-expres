import pymysql
from pymysql.cursors import DictCursor

# configuracion de la base de datos
DB_CONFIG = {
    'host': 'localhost',
    'user': 'root',  
    'password': '',  
    'database': 'paqueteexpress',
    'charset': 'utf8mb4',  # soporte para acentos y emojis
    'cursorclass': DictCursor
}

def get_db_connection():
    """Crea y retorna una conexión a la base de datos"""
    try:
        connection = pymysql.connect(**DB_CONFIG)
        return connection
    except Exception as e:
        print(f"Error conectando a la base de datos: {e}")
        return None

def execute_query(query, params=None, fetch_one=False, fetch_all=False):
    """
    Ejecuta una consulta SQL y retorna los resultados
    
    Args:
        query: La consulta SQL
        params: Parámetros para la consulta (opcional)
        fetch_one: Si es True, retorna solo un resultado
        fetch_all: Si es True, retorna todos los resultados
    """
    connection = get_db_connection()
    if not connection:
        return None
    
    try:
        with connection.cursor() as cursor:
            cursor.execute(query, params or ())
            
            if fetch_one:
                result = cursor.fetchone()
            elif fetch_all:
                result = cursor.fetchall()
            else:
                connection.commit()
                result = cursor.lastrowid or cursor.rowcount
                
        return result
    except Exception as e:
        print(f"Error ejecutando query: {e}")
        connection.rollback()
        return None
    finally:
        connection.close()