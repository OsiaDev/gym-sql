-- Tabla de planes
CREATE TABLE plan (
    uuidPlan UUID PRIMARY KEY NOT NULL,
    uuidEmpresa UUID NOT NULL,
    nombrePlan TEXT NOT NULL,
    precioPlan NUMERIC(10,2) NOT NULL,
    tipoPlan tipo_plan NOT NULL,
    cantidadPlan INTEGER NOT NULL, -- Si es 'TIEMPO', cantidad de meses (ej: 1, 6, 12). Si es 'USOS', cantidad de días de uso independiente que no vencen (ej: 15, 30).
    esMultiSede BOOLEAN NOT NULL DEFAULT FALSE, -- Determina si el pase sirve en cualquier sede de la empresa
    estadoPlan BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    
    CONSTRAINT fk_plan_empresa FOREIGN KEY (uuidEmpresa) REFERENCES empresa(uuidEmpresa)
);

-- Tabla puente para beneficios del plan
CREATE TABLE plan_beneficio (
    uuidPlanBeneficio UUID PRIMARY KEY NOT NULL,
    uuidPlan UUID NOT NULL,
    beneficio beneficio NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    
    CONSTRAINT fk_plan_beneficio_plan FOREIGN KEY (uuidPlan) REFERENCES plan(uuidPlan)
);

-- Índices
CREATE UNIQUE INDEX idx_plan_empresa_nombre ON plan(uuidEmpresa, nombrePlan);
CREATE UNIQUE INDEX idx_plan_beneficio_plan_beneficio ON plan_beneficio(uuidPlan, beneficio);

-- Comentarios
COMMENT ON TABLE plan IS 'Catálogo de planes que ofrece el gimnasio.';
COMMENT ON COLUMN plan.cantidadPlan IS 'Representa meses si el tipoPlan es TIEMPO, o días individuales/usos si el tipoPlan es USOS.';
COMMENT ON TABLE plan_beneficio IS 'Tabla pivote/cruce para asignar múltiples beneficios a un mismo plan.';