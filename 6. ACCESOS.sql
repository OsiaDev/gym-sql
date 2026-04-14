-- Tabla de accesos
CREATE TABLE acceso (
    uuidAcceso UUID PRIMARY KEY NOT NULL,
    uuidMembresia UUID NOT NULL,
    uuidSede UUID NOT NULL, -- Sede física por donde ingresó
    fechaAcceso TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    observaciones TEXT,
    
    CONSTRAINT fk_acceso_membresia FOREIGN KEY (uuidMembresia) REFERENCES membresia(uuidMembresia),
    CONSTRAINT fk_acceso_sede FOREIGN KEY (uuidSede) REFERENCES sede(uuidSede)
);

-- Índices
CREATE INDEX idx_acceso_membresia ON acceso(uuidMembresia);
CREATE INDEX idx_acceso_fecha ON acceso(fechaAcceso);

-- Comentarios
COMMENT ON TABLE acceso IS 'Registro de asistencia o entrada física al gimnasio. Las membresías por uso calcularán su consumo mediante el conteo de estos registros en el backend.';
COMMENT ON COLUMN acceso.observaciones IS 'Notas sobre el acceso, Ej. vino acompañado, sin toalla, etc.';
