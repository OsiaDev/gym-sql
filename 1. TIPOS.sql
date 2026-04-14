-- Rol de usuario del sistema
CREATE TYPE rol AS ENUM ('SUPER_ADMIN', 'PROPIETARIO', 'ADMIN', 'RECEPCIONISTA', 'ENTRENADOR');

-- Tipo de control del plan
CREATE TYPE tipo_plan AS ENUM ('TIEMPO', 'USOS');

-- Estado de membresía
CREATE TYPE estado_membresia AS ENUM ('ACTIVA', 'VENCIDA', 'CANCELADA');

-- Método de pago
CREATE TYPE metodo_pago AS ENUM ('EFECTIVO', 'TRANSFERENCIA', 'NEQUI', 'TARJETA');

-- Beneficios de los planes
CREATE TYPE beneficio AS ENUM ('ZONA_HUMEDA', 'CLASES_GRUPALES', 'INVITADOS', 'VALORACION_FISICA', 'ENTRENADOR_PERSONAL', 'MASAJES', 'ZONA_VIP');

-- Tipo de documento
CREATE TYPE tipo_documento AS ENUM ('CC', 'CE', 'PASAPORTE', 'NIT');
