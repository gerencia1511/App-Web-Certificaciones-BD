-- Usuarios y Roles
CREATE TABLE rol (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(50) UNIQUE NOT NULL
);

CREATE TABLE usuario (
    id SERIAL PRIMARY KEY,
    email VARCHAR(150) UNIQUE NOT NULL,
    contrasena BYTEA NOT NULL,    -- Guardar hash seguro
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    rol_id INTEGER REFERENCES rol(id),
    activo BOOLEAN DEFAULT TRUE,
    fecha_creacion TIMESTAMP DEFAULT NOW()
);

-- Empresas y representantes
CREATE TABLE empresa (
    id SERIAL PRIMARY KEY,
    nit VARCHAR(20) UNIQUE NOT NULL,
    razon_social VARCHAR(255) NOT NULL,
    pais VARCHAR(100),
    departamento VARCHAR(100),
    municipio VARCHAR(100),
    correo_principal VARCHAR(150),
    telefono_fijo VARCHAR(30),
    telefono_movil VARCHAR(30),
    usuario_id INTEGER REFERENCES usuario(id)
);

CREATE TABLE sede (
    id SERIAL PRIMARY KEY,
    empresa_id INTEGER REFERENCES empresa(id),
    direccion TEXT,
    pais VARCHAR(100),
    departamento VARCHAR(100),
    municipio VARCHAR(100)
);

CREATE TABLE representante_legal (
    id SERIAL PRIMARY KEY,
    empresa_id INTEGER REFERENCES empresa(id),
    tipo_documento VARCHAR(30),
    numero_documento VARCHAR(30),
    nombres VARCHAR(100),
    apellidos VARCHAR(100),
    pais VARCHAR(100),
    departamento VARCHAR(100),
    municipio VARCHAR(100),
    correo_personal VARCHAR(150),
    telefono_fijo VARCHAR(30),
    telefono_movil VARCHAR(30),
    documento_pdf BYTEA    -- Archivo PDF en la base
);

-- Solicitudes y alcance
CREATE TABLE solicitud (
    id SERIAL PRIMARY KEY,
    empresa_id INTEGER REFERENCES empresa(id),
    fecha_creacion TIMESTAMP DEFAULT NOW(),
    estado VARCHAR(30) DEFAULT 'Borrador',
    observaciones TEXT,
    esquema_certificacion VARCHAR(50),
    sistema_gestion TEXT,      -- si aplica
    usuario_solicitante INTEGER REFERENCES usuario(id)
);

CREATE TABLE alcance (
    id SERIAL PRIMARY KEY,
    solicitud_id INTEGER REFERENCES solicitud(id),
    tipo VARCHAR(30),  -- Producto, Proceso, Servicio
    descripcion TEXT,
    referencia_normativa TEXT,
    esquema_certificacion VARCHAR(50)
);

-- Recursos por alcance
CREATE TABLE persona_clave (
    id SERIAL PRIMARY KEY,
    alcance_id INTEGER REFERENCES alcance(id),
    nombres VARCHAR(100),
    cargo VARCHAR(100),
    formacion VARCHAR(100),
    experiencia TEXT
);

CREATE TABLE equipo_clave (
    id SERIAL PRIMARY KEY,
    alcance_id INTEGER REFERENCES alcance(id),
    descripcion TEXT,
    identificacion_interna VARCHAR(50),
    hoja_vida BYTEA   -- Archivo cargado
);

CREATE TABLE documento_proceso (
    id SERIAL PRIMARY KEY,
    alcance_id INTEGER REFERENCES alcance(id),
    descripcion TEXT,
    archivo BYTEA,     -- PDF, Word, Excel
    nombre_archivo VARCHAR(255)
);

-- Evaluadores, planificación y evaluaciones
CREATE TABLE evaluador (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100),
    telefono VARCHAR(30),
    direccion VARCHAR(200),
    etiquetas TEXT,
    costo_dia NUMERIC
);

CREATE TABLE actividad (
    id SERIAL PRIMARY KEY,
    solicitud_id INTEGER REFERENCES solicitud(id),
    evaluador_id INTEGER REFERENCES evaluador(id),
    fecha_inicio DATE,
    fecha_fin DATE,
    estado VARCHAR(30),
    descripcion TEXT,
    costo NUMERIC,
    tipo VARCHAR(50)      -- Laboratorio, Visita, etc.
);

CREATE TABLE evidencia (
    id SERIAL PRIMARY KEY,
    actividad_id INTEGER REFERENCES actividad(id),
    evaluador_id INTEGER REFERENCES evaluador(id),
    descripcion TEXT,
    archivo BYTEA,
    nombre_archivo VARCHAR(255),
    fecha_carga TIMESTAMP DEFAULT NOW(),
    estado VARCHAR(30)
);

-- Revisión y control
CREATE TABLE revision (
    id SERIAL PRIMARY KEY,
    actividad_id INTEGER REFERENCES actividad(id),
    revisor_id INTEGER REFERENCES usuario(id),
    conforme BOOLEAN,
    observaciones TEXT,
    fecha_revision TIMESTAMP DEFAULT NOW()
);

-- Certificados y expedientes
CREATE TABLE certificado (
    id SERIAL PRIMARY KEY,
    solicitud_id INTEGER REFERENCES solicitud(id),
    fecha_emision TIMESTAMP DEFAULT NOW(),
    archivo_pdf BYTEA,
    numero_certificado VARCHAR(50)
);

-- Seguimiento, quejas y sanciones
CREATE TABLE seguimiento (
    id SERIAL PRIMARY KEY,
    empresa_id INTEGER REFERENCES empresa(id),
    tipo VARCHAR(50),   -- Queja, Amonestación, Apelación, Sanción
    descripcion TEXT,
    estado VARCHAR(30),
    fecha_registro TIMESTAMP DEFAULT NOW(),
    archivo_evidencia BYTEA,
    nombre_archivo VARCHAR(255)
);

-- Log de auditoría
CREATE TABLE auditoria (
    id SERIAL PRIMARY KEY,
    usuario_id INTEGER REFERENCES usuario(id),
    accion TEXT,
    fecha TIMESTAMP DEFAULT NOW(),
    detalle TEXT,
    ip_origen VARCHAR(45)
);
