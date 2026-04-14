-- Tabla de usuarios
CREATE TABLE usuario (
    uuidUsuario UUID PRIMARY KEY NOT NULL,
    nombresUsuario TEXT NOT NULL,
	apellidosUsuario TEXT NOT NULL,
	nickUsuario TEXT NOT NULL,
    emailUsuario TEXT NOT NULL,
    passwordUsuario TEXT NOT NULL,
    estadoUsuario BOOLEAN NOT NULL DEFAULT TRUE,
    cuenta_verificada BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Índices
CREATE UNIQUE INDEX idx_usuario_email ON usuario(emailUsuario);
CREATE UNIQUE INDEX idx_usuario_nick ON usuario(nickUsuario);

-- Comentarios
COMMENT ON TABLE usuario IS 'Usuarios del sistema (administradores y recepcionistas del gimnasio)';
COMMENT ON COLUMN usuario.uuidUsuario IS 'Identificador único UUID del usuario';
COMMENT ON COLUMN usuario.nombresUsuario IS 'Nombres del usuario';
COMMENT ON COLUMN usuario.apellidosUsuario IS 'Apellidos del usuario';
COMMENT ON COLUMN usuario.emailUsuario IS 'Correo electrónico usado para autenticación';
COMMENT ON COLUMN usuario.nickUsuario IS 'Usuario usado para autenticación';
COMMENT ON COLUMN usuario.passwordUsuario IS 'Contraseña encriptada del usuario';
COMMENT ON COLUMN usuario.estadoUsuario IS 'Indica si el usuario está activo o inactivo';
COMMENT ON COLUMN usuario.cuenta_verificada IS 'Indica si el correo electrónico ha sido verificado';
COMMENT ON COLUMN usuario.created_at IS 'Fecha de creación del usuario';


-- Tabla de roles de usuarios
CREATE TABLE rol_usuario (
    uuidRolUsuario UUID PRIMARY KEY NOT NULL,
    uuidUsuario UUID NOT NULL,
    uuidEmpresa UUID NOT NULL,
    uuidSede UUID, -- Puede ser null si es un rol a nivel global de empresa, o tener ID para propietarios/entrenadores de sede
	rolUsuario rol NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
	
	CONSTRAINT fk_rol_usuario_usuario FOREIGN KEY (uuidUsuario) REFERENCES usuario(uuidUsuario),
	CONSTRAINT fk_rol_usuario_empresa FOREIGN KEY (uuidEmpresa) REFERENCES empresa(uuidEmpresa),
	CONSTRAINT fk_rol_usuario_sede FOREIGN KEY (uuidSede) REFERENCES sede(uuidSede)
);

-- Índices
CREATE UNIQUE INDEX idx_rol_usuario_contexto ON rol_usuario(uuidUsuario, uuidEmpresa, uuidSede, rolUsuario);

-- Comentarios
COMMENT ON TABLE rol_usuario IS 'Cruce de roles y usuarios';
COMMENT ON COLUMN rol_usuario.uuidRolUsuario IS 'Identificador único UUID del rol_usuario';
COMMENT ON COLUMN rol_usuario.uuidUsuario IS 'Identificador único UUID del usuario';
COMMENT ON COLUMN rol_usuario.rolUsuario IS 'Tipo de rol asignado';
COMMENT ON COLUMN rol_usuario.created_at IS 'Fecha de creación del rol_usuario';
