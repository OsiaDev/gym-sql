-- Tabla de clientes
CREATE TABLE cliente (
    uuidCliente UUID PRIMARY KEY NOT NULL,
    tipo_documento tipo_documento NOT NULL,
    numero_identificacion TEXT NOT NULL,
    nombresCliente TEXT NOT NULL,
    apellidosCliente TEXT NOT NULL,
    celularCliente TEXT,
    emailCliente TEXT UNIQUE,
    estadoCliente BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uk_cliente_documento UNIQUE (tipo_documento, numero_identificacion)
);

-- Tabla puente Cliente - Empresa (CRM Global Múltiples Franquicias)
CREATE TABLE cliente_empresa (
    uuidClienteEmpresa UUID PRIMARY KEY NOT NULL,
    uuidCliente UUID NOT NULL,
    uuidEmpresa UUID NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    
    CONSTRAINT fk_ce_cliente FOREIGN KEY (uuidCliente) REFERENCES cliente(uuidCliente),
    CONSTRAINT fk_ce_empresa FOREIGN KEY (uuidEmpresa) REFERENCES empresa(uuidEmpresa)
);

-- Tabla de membresias
CREATE TABLE membresia (
    uuidMembresia UUID PRIMARY KEY NOT NULL,
    uuidClienteEmpresa UUID NOT NULL,
    uuidPlan UUID NOT NULL,
    uuidSedeOrigen UUID NOT NULL, -- Sede donde se pagó o afilió el cliente
    fechaInicio DATE NOT NULL DEFAULT CURRENT_DATE,
    fechaFin DATE, -- Para un plan de TIEMPO se define el vencimiento; para USOS queda en NULL
    usosTotales INTEGER, -- Sólo aplica para plan de USOS: cantidad de pases o días que compró
    estadoMembresia estado_membresia NOT NULL DEFAULT 'ACTIVA',
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    
    CONSTRAINT fk_membresia_ce FOREIGN KEY (uuidClienteEmpresa) REFERENCES cliente_empresa(uuidClienteEmpresa),
    CONSTRAINT fk_membresia_plan FOREIGN KEY (uuidPlan) REFERENCES plan(uuidPlan),
    CONSTRAINT fk_membresia_sede FOREIGN KEY (uuidSedeOrigen) REFERENCES sede(uuidSede)
);

-- Índices
CREATE UNIQUE INDEX idx_cliente_empresa_unico ON cliente_empresa(uuidCliente, uuidEmpresa);
CREATE INDEX idx_membresia_ce ON membresia(uuidClienteEmpresa);
CREATE INDEX idx_membresia_estado ON membresia(estadoMembresia);
CREATE INDEX idx_membresia_fechas ON membresia(fechaInicio, fechaFin);
CREATE INDEX idx_membresia_plan ON membresia(uuidPlan);

-- Comentarios
COMMENT ON TABLE cliente IS 'Clientes registrados en el gimnasio a nivel global. Usa el par tipo_documento y numero_identificacion únicos, y email único global.';
COMMENT ON TABLE cliente_empresa IS 'CRM de Franquicia. Aisla e indica a qué empresas/cadenas pertenece o ha asistido un cliente global.';
COMMENT ON TABLE membresia IS 'Adquisición de un plan por parte del cliente_empresa, pudiendo ser mensual/anual o por paquetes de días/usos.';
COMMENT ON COLUMN membresia.fechaFin IS 'Fecha de caducidad obligatoria en planes por TIEMPO. No aplica en planes por USOS sin caducidad.';
COMMENT ON COLUMN membresia.usosTotales IS 'Cantidad de entradas o días válidos de la compra. Sus consumos se calcularán contando los registros de accesos reales.';