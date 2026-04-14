-- Tabla de pagos
CREATE TABLE pago (
    uuidPago UUID PRIMARY KEY NOT NULL,
    uuidMembresia UUID NOT NULL,
    montoPago NUMERIC(10,2) NOT NULL,
    metodoPago metodo_pago NOT NULL,
    fechaPago TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    referenciaPago TEXT, -- Utilizado para bancos, transacciones, baucher...
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    
    CONSTRAINT fk_pago_membresia FOREIGN KEY (uuidMembresia) REFERENCES membresia(uuidMembresia)
);

-- Índices
CREATE INDEX idx_pago_membresia ON pago(uuidMembresia);
CREATE INDEX idx_pago_fecha ON pago(fechaPago);
CREATE INDEX idx_pago_referencia ON pago(referenciaPago) WHERE referenciaPago IS NOT NULL;

-- Comentarios
COMMENT ON TABLE pago IS 'Registro e historial de todos los pagos realizados por la compra de membresías.';
COMMENT ON COLUMN pago.referenciaPago IS 'Referencia en caso de transferencias, baucher de tarjetas, códigos de Nequi, etc.';