from database import execute_query

print("Probando conexión a la base de datos...")

# probamos consulta simple
query = "SELECT * FROM usuarios WHERE email = %s"
resultado = execute_query(query, ("juan@paquexpress.com",), fetch_one=True)

print("\n Resultado de la consulta:")
print(resultado)

if resultado:
    print(f"\n Usuario encontrado:")
    print(f"   ID: {resultado['id']}")
    print(f"   Nombre: {resultado['nombre']}")
    print(f"   Email: {resultado['email']}")
    print(f"   Password Hash: {resultado['password_hash'][:50]}...")
    
    # probamos verificacion de contraseña
    from passlib.context import CryptContext
    pwd_context = CryptContext(schemes=["bcrypt"], deprecated="auto")
    
    password_correcta = pwd_context.verify("admin123", resultado['password_hash'])
    
    print(f"\n Verificación de contraseña:")
    print(f"   Contraseña 'admin123' es correcta: {password_correcta}")
    
else:
    print("\n No se encontró el usuario")