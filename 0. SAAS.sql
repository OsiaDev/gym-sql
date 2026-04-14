-- Entidades maestras para la arquitectura SaaS (Inquilinos y Sucursales)

-- Tabla de empresas o marcas de gimnasios
CREATE TABLE empresa (
    uuidEmpresa UUID PRIMARY KEY NOT NULL,
    nombreEmpresa TEXT NOT NULL,
    nitEmpresa TEXT UNIQUE, -- Identificación tributaria, RUT, etc.
    estadoEmpresa BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Tabla de sedes o sucursales físicas correspondientes a una empresa
CREATE TABLE sede (
    uuidSede UUID PRIMARY KEY NOT NULL,
    uuidEmpresa UUID NOT NULL,
    nombreSede TEXT NOT NULL,
    direccionSede TEXT,
    ciudadSede TEXT,
    estadoSede BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    
    CONSTRAINT fk_sede_empresa FOREIGN KEY (uuidEmpresa) REFERENCES empresa(uuidEmpresa)
);

-- Índices
CREATE INDEX idx_sede_empresa ON sede(uuidEmpresa);

-- Comentarios
COMMENT ON TABLE empresa IS 'La franquicia corporativa, marca de gimnasio o inversor (Inquilino SaaS principal).';
COMMENT ON TABLE sede IS 'Punto físico o sucursal donde opera el gimnasio.';
