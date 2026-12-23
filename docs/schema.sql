USE gestor_entrenamientos;
GO

CREATE TABLE usuarios (
    id        INT IDENTITY(1,1) NOT NULL,
    email     NVARCHAR(150)     NOT NULL,
    password  NVARCHAR(255)     NOT NULL,
    rol       NVARCHAR(20)      NOT NULL,
    activo    BIT               NOT NULL DEFAULT 1,

    CONSTRAINT PK_usuarios PRIMARY KEY (id),
    CONSTRAINT UQ_usuarios_email UNIQUE (email),
    CONSTRAINT CK_usuarios_rol CHECK (rol IN ('ADMIN', 'PROFESOR', 'ALUMNO'))
);
GO

USE gestor_entrenamientos;
GO

CREATE TABLE profesores (
    id              INT IDENTITY(1,1) NOT NULL,
    usuario_id      INT               NOT NULL,
    nombre          NVARCHAR(80)      NOT NULL,
    apellido        NVARCHAR(80)      NOT NULL,
    telefono        NVARCHAR(30)      NULL,
    limite_alumnos  INT               NOT NULL DEFAULT 20,

    CONSTRAINT PK_profesores PRIMARY KEY (id),
    CONSTRAINT UQ_profesores_usuario UNIQUE (usuario_id),
    CONSTRAINT FK_profesores_usuarios
        FOREIGN KEY (usuario_id) REFERENCES usuarios (id),
    CONSTRAINT CK_profesores_limite CHECK (limite_alumnos > 0)
);
GO

USE gestor_entrenamientos;
GO

CREATE TABLE planes (
    id                  INT IDENTITY(1,1) NOT NULL,
    profesor_id         INT               NOT NULL,
    nombre              NVARCHAR(100)     NOT NULL,
    tipo_entrenamiento  NVARCHAR(50)      NOT NULL,
    precio              DECIMAL(10,2)     NOT NULL,
    activo              BIT               NOT NULL DEFAULT 1,

    CONSTRAINT PK_planes PRIMARY KEY (id),
    CONSTRAINT FK_planes_profesores
        FOREIGN KEY (profesor_id) REFERENCES profesores (id),
    CONSTRAINT CK_planes_precio CHECK (precio >= 0)
);
GO

USE gestor_entrenamientos;
GO

CREATE TABLE alumnos (
    id                INT IDENTITY(1,1) NOT NULL,
    usuario_id        INT               NOT NULL,
    profesor_id       INT               NOT NULL,
    plan_id           INT               NULL,
    nombre            NVARCHAR(80)      NOT NULL,
    apellido          NVARCHAR(80)      NOT NULL,
    telefono          NVARCHAR(30)      NULL,
    fecha_nacimiento  DATE              NULL,
    objetivo          NVARCHAR(200)     NULL,
    fecha_alta        DATE              NOT NULL DEFAULT GETDATE(),
    activo            BIT               NOT NULL DEFAULT 1,

    CONSTRAINT PK_alumnos PRIMARY KEY (id),
    CONSTRAINT UQ_alumnos_usuario UNIQUE (usuario_id),
    CONSTRAINT FK_alumnos_usuarios
        FOREIGN KEY (usuario_id) REFERENCES usuarios (id),
    CONSTRAINT FK_alumnos_profesores
        FOREIGN KEY (profesor_id) REFERENCES profesores (id),
    CONSTRAINT FK_alumnos_planes
        FOREIGN KEY (plan_id) REFERENCES planes (id)
);
GO

USE gestor_entrenamientos;
GO

CREATE TABLE ejercicios (
    id               INT IDENTITY(1,1) NOT NULL,
    profesor_id      INT               NOT NULL,
    nombre           NVARCHAR(100)     NOT NULL,
    descripcion      NVARCHAR(500)     NULL,
    grupo_muscular   NVARCHAR(50)      NULL,
    ruta_media       NVARCHAR(255)     NULL,
    activo           BIT               NOT NULL DEFAULT 1,

    CONSTRAINT PK_ejercicios PRIMARY KEY (id),
    CONSTRAINT FK_ejercicios_profesores
        FOREIGN KEY (profesor_id) REFERENCES profesores (id),
    CONSTRAINT UQ_ejercicios_profesor_nombre UNIQUE (profesor_id, nombre)
);
GO

USE gestor_entrenamientos;
GO

CREATE TABLE rutinas (
    id              INT IDENTITY(1,1) NOT NULL,
    alumno_id       INT               NOT NULL,
    nombre          NVARCHAR(100)     NOT NULL,
    descripcion     NVARCHAR(500)     NULL,
    fecha_creacion  DATE              NOT NULL DEFAULT GETDATE(),
    activa          BIT               NOT NULL DEFAULT 1,

    CONSTRAINT PK_rutinas PRIMARY KEY (id),
    CONSTRAINT FK_rutinas_alumnos
        FOREIGN KEY (alumno_id) REFERENCES alumnos (id)
);
GO

USE gestor_entrenamientos;
GO

CREATE TABLE rutina_ejercicios (
    id            INT IDENTITY(1,1) NOT NULL,
    rutina_id     INT               NOT NULL,
    ejercicio_id  INT               NOT NULL,
    orden         INT               NOT NULL,
    series        INT               NOT NULL,
    repeticiones  INT               NOT NULL,
    peso_kg       DECIMAL(6,2)      NULL,
    descanso_seg  INT               NULL,
    notas         NVARCHAR(300)     NULL,

    CONSTRAINT PK_rutina_ejercicios PRIMARY KEY (id),
    CONSTRAINT FK_re_rutinas
        FOREIGN KEY (rutina_id) REFERENCES rutinas (id)
        ON DELETE CASCADE,
    CONSTRAINT FK_re_ejercicios
        FOREIGN KEY (ejercicio_id) REFERENCES ejercicios (id),
    CONSTRAINT UQ_re_rutina_orden UNIQUE (rutina_id, orden),
    CONSTRAINT CK_re_series CHECK (series > 0),
    CONSTRAINT CK_re_repeticiones CHECK (repeticiones > 0),
    CONSTRAINT CK_re_peso CHECK (peso_kg IS NULL OR peso_kg >= 0)
);
GO