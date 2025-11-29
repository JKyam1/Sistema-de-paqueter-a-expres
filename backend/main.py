from fastapi import FastAPI, HTTPException, File, UploadFile, Form
from fastapi.middleware.cors import CORSMiddleware
from pydantic import BaseModel
from passlib.context import CryptContext
from datetime import datetime
import base64
from database import execute_query

# la creacion de la aplicacion en  fastapi
app = FastAPI(title="Paquexpress API")

# CORS para que flutter pueda conectarse
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

# configuracion para encriptar contraseñas 
pwd_context = CryptContext(schemes=["bcrypt"], deprecated="auto")

# MODELOS DE DATOS 

class LoginRequest(BaseModel):
    email: str
    password: str

class EntregaRequest(BaseModel):
    paquete_id: int
    usuario_id: int
    foto_base64: str
    latitud: float
    longitud: float
    notas: str = ""

# RUTAS DE LA API 

@app.get("/")
def root():
    """Ruta principal - Verificar que la API funciona"""
    return {
        "mensaje": "API de Paquexpress funcionando correctamente",
        "version": "1.0",
        "endpoints": [
            "/login",
            "/paquetes/{usuario_id}",
            "/entregar",
            "/usuarios"
        ]
    }

@app.post("/login")
def login(datos: LoginRequest):
    """
    Endpoint para login de usuarios
    Recibe email y password, retorna datos del usuario si es correcto
    """
    # buscar usuario por correo
    query = "SELECT * FROM usuarios WHERE email = %s AND activo = TRUE"
    usuario = execute_query(query, (datos.email,), fetch_one=True)
    
    if not usuario:
        raise HTTPException(status_code=401, detail="Email o contraseña incorrectos")
    
    # verificar la contraseña
    if not pwd_context.verify(datos.password, usuario['password_hash']):
        raise HTTPException(status_code=401, detail="Email o contraseña incorrectos")
    
    # regresar los datos del usuario
    return {
        "success": True,
        "usuario": {
            "id": usuario['id'],
            "nombre": usuario['nombre'],
            "email": usuario['email']
        }
    }

@app.get("/paquetes/{usuario_id}")
def obtener_paquetes(usuario_id: int):
    """
    Obtiene todos los paquetes asignados a un usuario
    Solo muestra paquetes pendientes o en ruta
    """
    query = """
        SELECT 
            p.id,
            p.id_unico,
            p.destinatario,
            p.direccion,
            p.telefono,
            p.estado
        FROM paquetes p
        WHERE p.usuario_asignado = %s 
        AND p.estado IN ('pendiente', 'en_ruta')
        ORDER BY p.fecha_asignacion DESC
    """
    
    paquetes = execute_query(query, (usuario_id,), fetch_all=True)
    
    if not paquetes:
        return {"paquetes": [], "mensaje": "No hay paquetes asignados"}
    
    return {"paquetes": paquetes}

@app.post("/entregar")
def registrar_entrega(datos: EntregaRequest):
    """
    Registra una entrega con foto, GPS y actualiza el estado del paquete
    """
    try:
        # chacar que el paquete existe
        query_paquete = "SELECT * FROM paquetes WHERE id = %s"
        paquete = execute_query(query_paquete, (datos.paquete_id,), fetch_one=True)
        
        if not paquete:
            raise HTTPException(status_code=404, detail="Paquete no encontrado")
        
        # agregar registro de entrega
        query_entrega = """
            INSERT INTO entregas 
            (paquete_id, usuario_id, foto_evidencia, latitud, longitud, notas)
            VALUES (%s, %s, %s, %s, %s, %s)
        """
        
        resultado = execute_query(
            query_entrega,
            (
                datos.paquete_id,
                datos.usuario_id,
                datos.foto_base64,
                datos.latitud,
                datos.longitud,
                datos.notas
            )
        )
        
        if not resultado:
            raise HTTPException(status_code=500, detail="Error al guardar la entrega")
        
        # actualizamos el estado del paquete a entregado
        query_actualizar = """
            UPDATE paquetes 
            SET estado = 'entregado' 
            WHERE id = %s
        """
        execute_query(query_actualizar, (datos.paquete_id,))
        
        return {
            "success": True,
            "mensaje": "Entrega registrada correctamente",
            "entrega_id": resultado
        }
        
    except Exception as e:
        raise HTTPException(status_code=500, detail=f"Error al procesar entrega: {str(e)}")

@app.get("/usuarios")
def listar_usuarios():
    """
    Lista todos los usuarios activos (para debugging)
    """
    query = "SELECT id, nombre, email FROM usuarios WHERE activo = TRUE"
    usuarios = execute_query(query, fetch_all=True)
    return {"usuarios": usuarios}

@app.get("/entregas/{paquete_id}")
def obtener_entrega(paquete_id: int):
    """
    Obtiene los detalles de una entrega específica
    """
    query = """
        SELECT 
            e.*,
            p.id_unico,
            p.destinatario,
            u.nombre as nombre_repartidor
        FROM entregas e
        JOIN paquetes p ON e.paquete_id = p.id
        JOIN usuarios u ON e.usuario_id = u.id
        WHERE e.paquete_id = %s
    """
    
    entrega = execute_query(query, (paquete_id,), fetch_one=True)
    
    if not entrega:
        raise HTTPException(status_code=404, detail="Entrega no encontrada")
    
    return entrega

# INICIAR SERVIDOR

if __name__ == "__main__":
    import uvicorn
    print("Iniciando servidor Paquexpress API...")
    print("URL: http://localhost:8000")
    print("Docs: http://localhost:8000/docs")
    uvicorn.run(app, host="0.0.0.0", port=8000)