CREATE DATABASE sirioLab3;

USE sirioLab3;

CREATE TABLE razas (
    idRaza INT PRIMARY KEY IDENTITY(1,1),
    raza VARCHAR(30) NOT NULL,
    especie VARCHAR(30) NOT NULL
);

CREATE TABLE centroVeterinario (
    idCentroVeterinario INT PRIMARY KEY IDENTITY(1,1),
    nombreCentroVeterinario VARCHAR(100) NOT NULL,
    nit VARCHAR(30) NOT NULL,
    tipoDePersona VARCHAR(20) NOT NULL,
    representanteLegal VARCHAR(100) NOT NULL,
    direccion VARCHAR(100) NOT NULL,
    horarioAtencion VARCHAR(100) NOT NULL
);
ALTER TABLE centroVeterinario
ADD CONSTRAINT UQ_CentroVeterinario_Nit UNIQUE (nit);

ALTER TABLE centroVeterinario
ADD CONSTRAINT CK_CentroVeterinario_TipoPersona
CHECK (tipoDePersona IN ('Natural', 'Juridica'));

ALTER TABLE centroVeterinario
ADD CONSTRAINT DF_CentroVeterinario_Horario DEFAULT ('Lunes a Viernes 8:00-18:00') FOR horarioAtencion;


CREATE TABLE contactosCentro (
    idContacto INT PRIMARY KEY IDENTITY(1,1),
    idCentroVeterinario INT NOT NULL,
    nombreContacto VARCHAR(100) NOT NULL,
    cargo VARCHAR(50) NOT NULL,
    telefono VARCHAR(30) NOT NULL,
    correoElectronico VARCHAR(100) NOT NULL,
    FOREIGN KEY (idCentroVeterinario) REFERENCES centroVeterinario(idCentroVeterinario)
);

CREATE TABLE parametros (
    idParametro INT PRIMARY KEY IDENTITY(1,1),
    examen VARCHAR(50) NOT NULL,
    nombreParametro VARCHAR(100) NOT NULL,
    unidades VARCHAR(20),
    referenciaCaninos VARCHAR(50),
    referenciaFelinos VARCHAR(50),
    referenciaAviar VARCHAR(50),
    referenciaLagomorfo VARCHAR(50),
    referenciaBovino VARCHAR(50),
    referenciaEquino VARCHAR(50)
);

CREATE TABLE examen (
    idExamen INT PRIMARY KEY IDENTITY(1,1),
    nombreExamen VARCHAR(50) NOT NULL,
    tipoDeMuestra VARCHAR(50) NOT NULL,
    estabilidad VARCHAR(50) NOT NULL,
    estabilidadCentrifugada VARCHAR(50) NOT NULL,
    tiempoDeReporte VARCHAR(50) NOT NULL,
    laboratorioProceso VARCHAR(50) NOT NULL
);
ALTER TABLE examen
ADD CONSTRAINT UQ_examen_nombre UNIQUE (nombreExamen);

ALTER TABLE examen
ADD CONSTRAINT CK_examen_tipoDeMuestra
CHECK (tipoDeMuestra IN (
    'Hisopo de oído',
    'Secreción / Tejido',
    'Orina',
    'Materia fecal',
    'Sangre',
    'Sangre EDTA',
    'Plasma',
    'Plasma citratado',
    'Suero'
));

CREATE TABLE examenParametros (
    idExamen INT NOT NULL,
    idParametro INT NOT NULL,
    PRIMARY KEY (idExamen, idParametro),
    FOREIGN KEY (idExamen) REFERENCES examen(idExamen),
    FOREIGN KEY (idParametro) REFERENCES parametros(idParametro)
);

CREATE TABLE pacientes (
    codigoPaciente INT PRIMARY KEY IDENTITY(1,1),
    nombrePaciente VARCHAR(50) NOT NULL,
    idCentroVeterinario INT NOT NULL,
    historiaClinica VARCHAR(50) NOT NULL,
    medicoVeterinario VARCHAR(50) NOT NULL,
    especie VARCHAR(30) NOT NULL,
    idRaza INT NOT NULL,
    edadEnAnios INT NOT NULL CHECK (edadEnAnios >= 0),
    propietario VARCHAR(50) NOT NULL,
    observaciones VARCHAR(200),
    urgenciaVital VARCHAR(20),
    FOREIGN KEY (idCentroVeterinario) REFERENCES centroVeterinario(idCentroVeterinario),
    FOREIGN KEY (idRaza) REFERENCES razas(idRaza)
);

CREATE TABLE pacienteExamen (
    idPacienteExamen INT PRIMARY KEY IDENTITY(1,1),
    codigoPaciente INT NOT NULL,
    idExamen INT NOT NULL,
    fechaToma DATETIME NOT NULL,
    observaciones VARCHAR(200),
    FOREIGN KEY (codigoPaciente) REFERENCES pacientes(codigoPaciente),
    FOREIGN KEY (idExamen) REFERENCES examen(idExamen)
);

CREATE TABLE resultados (
    codigoPaciente INT NOT NULL,
    idExamen INT NOT NULL,
    idParametro INT NOT NULL,
    valorResultado VARCHAR(50) NOT NULL,
    fechaResultado DATE NOT NULL,
    FOREIGN KEY (codigoPaciente) REFERENCES pacientes(codigoPaciente),
    FOREIGN KEY (idExamen, idParametro) REFERENCES examenParametros(idExamen, idParametro),
    PRIMARY KEY (codigoPaciente, idExamen, idParametro)
);
INSERT INTO razas (raza, especie) VALUES
('Labrador Retriever', 'Canino'),
('Golden Retriever', 'Canino'),
('Pastor Alemán', 'Canino'),
('Bulldog Inglés', 'Canino'),
('Beagle', 'Canino'),
('Rottweiler', 'Canino'),
('Yorkshire Terrier', 'Canino'),
('Boxer', 'Canino'),
('Chihuahua', 'Canino'),
('Dálmata', 'Canino'),
('Schnauzer Miniatura', 'Canino'),
('Doberman', 'Canino'),
('Shih Tzu', 'Canino'),
('Husky Siberiano', 'Canino'),
('Pomerania', 'Canino'),
('Cocker Spaniel', 'Canino'),
('Bulldog Francés', 'Canino'),
('Mastín Napolitano', 'Canino'),
('San Bernardo', 'Canino'),
('Akita Inu', 'Canino'),
('Samoyedo', 'Canino'),
('Weimaraner', 'Canino'),
('Border Collie', 'Canino'),
('Setter Irlandés', 'Canino'),
('Terranova', 'Canino'),
('Basset Hound', 'Canino'),
('Fox Terrier', 'Canino'),
('Shar Pei', 'Canino'),
('Whippet', 'Canino'),
('Maltés', 'Canino'),
('Lhasa Apso', 'Canino'),
('Galgo Español', 'Canino'),
('Kangal', 'Canino'),
('Pastor Belga Malinois', 'Canino'),
('Cane Corso', 'Canino'),
('Boston Terrier', 'Canino'),
('Alaskan Malamute', 'Canino'),
('Staffordshire Bull Terrier', 'Canino'),
('Basenji', 'Canino'),
('Pointer Inglés', 'Canino'),

('Persa', 'Felino'),
('Siamés', 'Felino'),
('Maine Coon', 'Felino'),
('Bengalí', 'Felino'),
('Siberiano', 'Felino'),
('British Shorthair', 'Felino'),
('Scottish Fold', 'Felino'),
('Ragdoll', 'Felino'),
('Sphynx', 'Felino'),
('Angora Turco', 'Felino'),
('Azul Ruso', 'Felino'),
('Abisinio', 'Felino'),
('Burmés', 'Felino'),
('Manx', 'Felino'),
('Cornish Rex', 'Felino'),
('Devon Rex', 'Felino'),
('Oriental', 'Felino'),
('Savannah', 'Felino'),
('Singapura', 'Felino'),
('Toyger', 'Felino'),
('Selkirk Rex', 'Felino'),
('Chartreux', 'Felino'),
('Ocicat', 'Felino'),
('Himalayo', 'Felino'),
('Tonquinés', 'Felino'),
('Korat', 'Felino'),
('LaPerm', 'Felino'),
('Balinese', 'Felino'),
('Munchkin', 'Felino'),
('Exótico de Pelo Corto', 'Felino'),

('Holstein', 'Bovino'),
('Jersey', 'Bovino'),
('Normando', 'Bovino'),
('Pardo Suizo', 'Bovino'),
('Angus', 'Bovino'),
('Hereford', 'Bovino'),
('Brahman', 'Bovino'),
('Gyr', 'Bovino'),
('Simmental', 'Bovino'),
('Charolais', 'Bovino'),
('Nelore', 'Bovino'),
('Romosinuano', 'Bovino'),
('Costeño con Cuernos', 'Bovino'),
('Criollo Colombiano', 'Bovino'),
('Blanco Orejinegro', 'Bovino'),
('Sanmartinero', 'Bovino'),
('Chianina', 'Bovino'),
('Limousin', 'Bovino'),
('Piemontese', 'Bovino'),
('Shorthorn', 'Bovino'),

('Pura Sangre Inglés', 'Equino'),
('Árabe', 'Equino'),
('Andaluz', 'Equino'),
('Percherón', 'Equino'),
('Appaloosa', 'Equino'),
('Criollo Colombiano', 'Equino'),
('Paso Fino', 'Equino'),
('Mustang', 'Equino'),
('Cuarto de Milla', 'Equino'),
('Frisón', 'Equino'),
('Morgan', 'Equino'),
('Trotón Gallego', 'Equino'),
('Lipizzano', 'Equino'),
('Shire', 'Equino'),
('Clydesdale', 'Equino'),
('Hackney', 'Equino'),
('Campeiro', 'Equino'),
('Trakehner', 'Equino'),
('Hanoveriano', 'Equino'),
('Oldenburg', 'Equino'),

('Neozelandés Blanco', 'Lagomorfo'),
('Californiano', 'Lagomorfo'),
('Gigante de Flandes', 'Lagomorfo'),
('Rex', 'Lagomorfo'),
('Angora', 'Lagomorfo'),
('Cabeza de León', 'Lagomorfo'),
('Mini Lop', 'Lagomorfo'),
('Holland Lop', 'Lagomorfo'),
('Dutch', 'Lagomorfo'),
('English Spot', 'Lagomorfo'),
('Tan', 'Lagomorfo'),
('Mini Rex', 'Lagomorfo'),
('Silver Marten', 'Lagomorfo'),
('Champagne DArgent', 'Lagomorfo'),
('Flemish Giant', 'Lagomorfo'),
('Rhode Island Red', 'Aviar'),
('Plymouth Rock', 'Aviar'),
('Leghorn', 'Aviar'),
('Cornish', 'Aviar'),
('Orpington', 'Aviar'),
('Sussex', 'Aviar'),
('Cochinchina', 'Aviar'),
('Wyandotte', 'Aviar'),
('Brahma', 'Aviar'),
('Marans', 'Aviar'),
('Araucana', 'Aviar'),
('Polaca', 'Aviar'),
('Sedosa', 'Aviar'),
('Campine', 'Aviar'),
('Fayoumi', 'Aviar'),
('Serama', 'Aviar'),
('Cubalaya', 'Aviar'),
('Andaluza Azul', 'Aviar'),
('Gallina de Guinea', 'Aviar'),
('Pato Pekín', 'Aviar'),
('Pato Muscovy', 'Aviar'),
('Ganso Embden', 'Aviar'),
('Ganso Toulouse', 'Aviar'),
('Pavo Real Azul', 'Aviar'),
('Pavo Bronce', 'Aviar'),
('Iguana Verde', 'Reptil'),
('Boa Constrictor', 'Reptil'),
('Gecko Leopardo', 'Reptil'),
('Pitón Real', 'Reptil'),
('Dragón Barbudo', 'Reptil'),
('Cacatúa', 'Ave Exótica'),
('Guacamayo Azul y Amarillo', 'Ave Exótica'),
('Loro Amazónico', 'Ave Exótica'),
('Periquito Australiano', 'Ave Exótica'),
('Canario', 'Ave Exótica');
INSERT INTO centroVeterinario (nombreCentroVeterinario, nit, tipoDePersona, representanteLegal, direccion, horarioAtencion)
VALUES
('AQUAVET', '900123001', 'Jurídica', 'Laura Ospina Ramírez', 'Cra 45 #23-10, Medellín', 'Lunes a Sábado 8am-6pm'),
('CLINICA VETERINARIA NUEVO OCCIDENTE', '900123002', 'Jurídica', 'Carlos Pérez Gómez', 'Cl 80 #65-20, Medellín', 'Lunes a Domingo 7am-9pm'),
('LAURA VANESSA GARCES GOEZ', '900123003', 'Natural', 'Laura Vanessa Garcés Goez', 'Cl 50 #40-22, Medellín', 'Lunes a Viernes 9am-5pm'),
('VET LEIDY CUCAITA', '900123004', 'Natural', 'Leidy Cucaita Rojas', 'Cra 33 #12-45, Bello', 'Lunes a Sábado 8am-5pm'),
('DANVET CLINICA VETERINARIA', '900123005', 'Jurídica', 'Andrés Restrepo Torres', 'Cl 60 #25-18, Itagüí', 'Lunes a Domingo 7am-10pm'),
('KOKOPETS NIQUIA', '900123006', 'Jurídica', 'Marcela López Quintero', 'Av 30 #45-90, Bello', 'Lunes a Sábado 8am-8pm'),
('DOG+CAT', '900123007', 'Jurídica', 'Felipe Gómez Salazar', 'Cra 70 #50-15, Medellín', 'Lunes a Domingo 8am-9pm'),
('CANINOS Y FELINOS (VELÓDROMO)', '900123008', 'Jurídica', 'Juliana Martínez Arias', 'Cl 47D #72-13, Medellín', 'Lunes a Sábado 7am-7pm'),
('CVP', '900123009', 'Jurídica', 'Natalia Ríos Zapata', 'Cra 52 #28-16, Medellín', 'Lunes a Viernes 8am-6pm'),
('SABIAVET', '900123010', 'Jurídica', 'Camilo Restrepo Mejía', 'Cl 45 #32-22, Envigado', 'Lunes a Sábado 9am-7pm'),
('TRANQUI VET', '900123011', 'Jurídica', 'Andrea Sánchez Botero', 'Cl 12 #22-33, Medellín', 'Lunes a Domingo 8am-8pm'),
('YENNYVET', '900123012', 'Natural', 'Yenny Álvarez López', 'Cra 50 #34-20, Bello', 'Lunes a Sábado 8am-5pm'),
('FINCA URBANA ESTADIO', '900123013', 'Jurídica', 'Esteban Quintero Hoyos', 'Cra 70 #45-25, Medellín', 'Lunes a Domingo 9am-6pm'),
('GENESIS VET', '900123014', 'Jurídica', 'Mónica Ramírez Calle', 'Cl 22 #44-60, Medellín', 'Lunes a Sábado 8am-7pm'),
('SAN LUIS', '900123015', 'Jurídica', 'Héctor Vargas Londoño', 'Cra 65 #35-12, Medellín', 'Lunes a Domingo 7am-9pm'),
('HV CATDOG', '900123016', 'Jurídica', 'Paola Castaño Henao', 'Cl 10 #20-15, Medellín', 'Lunes a Domingo 24h'),
('BIAVET', '900123017', 'Jurídica', 'Mauricio Gutiérrez Patiño', 'Cra 15 #14-08, Medellín', 'Lunes a Sábado 8am-6pm'),
('SAFARI', '900123018', 'Jurídica', 'Carolina Arias Marín', 'Cl 55 #28-34, Envigado', 'Lunes a Domingo 7am-10pm'),
('HOSPITAL CANINOS Y FELINOS', '900123019', 'Jurídica', 'David Roldán Pérez', 'Cra 44 #29-21, Medellín', 'Lunes a Domingo 24h'),
('CASA AGROPECUARIA ITAGÜÍ', '900123020', 'Jurídica', 'Patricia Jaramillo Cardona', 'Cl 38 #50-55, Itagüí', 'Lunes a Sábado 8am-6pm'),
('SPIKES', '900123021', 'Natural', 'Juan Esteban Mejía', 'Cra 65 #40-23, Medellín', 'Lunes a Viernes 9am-5pm'),
('CATPER', '900123022', 'Jurídica', 'Laura Pérez Montoya', 'Cl 23 #33-12, Medellín', 'Lunes a Sábado 8am-7pm'),
('CATDOG', '900123023', 'Jurídica', 'Santiago Ruiz Herrera', 'Cra 48 #32-16, Medellín', 'Lunes a Domingo 9am-8pm'),
('VALERIA MONTOYA', '900123024', 'Natural', 'Valeria Montoya', 'Cra 10 #20-10, Medellín', 'Lunes a Viernes 9am-5pm'),
('CLINICA VETERINARIA GUARDIAN', '900123025', 'Jurídica', 'Andrés Correa Cárdenas', 'Cl 66 #52-14, Bello', 'Lunes a Domingo 8am-9pm'),
('DOCTOR PACHO', '900123026', 'Natural', 'Francisco Gómez López', 'Cl 80 #15-25, Medellín', 'Lunes a Sábado 8am-5pm'),
('FU ESTADIO', '900123027', 'Jurídica', 'María Fernanda Vélez', 'Cra 70 #45-12, Medellín', 'Lunes a Domingo 7am-7pm'),
('PELOS Y BIGOTES', '900123028', 'Jurídica', 'Diana Marcela Torres', 'Cl 12 #30-14, Medellín', 'Lunes a Sábado 8am-6pm'),
('SIRIO', '900123029', 'Jurídica', 'Julián Restrepo Alzate', 'Cra 25 #12-33, Medellín', 'Lunes a Viernes 8am-6pm'),
('MAXCOTAS CENTER CABECERA', '900123030', 'Jurídica', 'Cristian Salazar Hoyos', 'Cl 40 #33-22, Bucaramanga', 'Lunes a Domingo 9am-8pm'),
('JUAN RIOS', '900123031', 'Natural', 'Juan Ríos Valencia', 'Cra 22 #11-25, Medellín', 'Lunes a Viernes 9am-5pm'),
('LUMIVET', '900123032', 'Jurídica', 'Tatiana Morales Villa', 'Cl 19 #44-15, Medellín', 'Lunes a Sábado 8am-6pm'),
('ACUARIO NATURALIA', '900123033', 'Jurídica', 'Mauricio Palacio Londoño', 'Cra 33 #50-20, Medellín', 'Lunes a Domingo 8am-8pm'),
('ESTER GAÑAN', '900123034', 'Natural', 'Ester Gañán Castaño', 'Cl 27 #22-18, Medellín', 'Lunes a Viernes 9am-5pm'),
('MEDICAL CENTER', '900123035', 'Jurídica', 'Natalia Herrera Jiménez', 'Cra 45 #30-12, Medellín', 'Lunes a Sábado 8am-7pm'),
('CATDOG HOSPITAL VETERINARIO', '900123036', 'Jurídica', 'Felipe Morales Zapata', 'Cl 50 #65-20, Medellín', 'Lunes a Domingo 24h'),
('ESM LAB', '900123037', 'Jurídica', 'Claudia Rodríguez Vélez', 'Cra 18 #33-45, Medellín', 'Lunes a Viernes 8am-6pm'),
('CYF VELODROMO', '900123038', 'Jurídica', 'Germán Suárez Mejía', 'Cl 48 #72-30, Medellín', 'Lunes a Domingo 7am-9pm'),
('MAXCOTAS CENTER', '900123039', 'Jurídica', 'Paula Arango Ríos', 'Cl 22 #14-33, Bucaramanga', 'Lunes a Domingo 8am-8pm'),
('LA PET', '900123040', 'Jurídica', 'Sofía González Restrepo', 'Cra 55 #34-18, Medellín', 'Lunes a Sábado 9am-7pm'),
('HEMATOVET', '900123041', 'Jurídica', 'Jorge Mario Rincón', 'Cl 70 #21-20, Medellín', 'Lunes a Viernes 8am-6pm'),
('ONCA PET SHOP', '900123042', 'Jurídica', 'Tatiana Ocampo Zapata', 'Cl 19 #22-45, Medellín', 'Lunes a Sábado 10am-8pm'),
('CLINICA VETERINARIA LOS PERRITOS', '900123043', 'Jurídica', 'Ana María Cuervo Gómez', 'Cra 44 #12-60, Medellín', 'Lunes a Sábado 8am-6pm'),
('PLANETA ANIMAL', '900123044', 'Jurídica', 'Santiago Castaño Pérez', 'Cl 88 #14-22, Medellín', 'Lunes a Domingo 9am-7pm'),
('DENTAL PETS', '900123045', 'Jurídica', 'Liliana Montoya Quiceno', 'Cra 18 #40-10, Medellín', 'Lunes a Sábado 8am-5pm'),
('AMARÚ CENTRO VETERINARIO', '900123046', 'Jurídica', 'Esteban Ramírez Osorio', 'Cl 55 #10-25, Medellín', 'Lunes a Domingo 8am-8pm'),
('DOGOHOMEVET', '900123047', 'Natural', 'Camila Torres Rivera', 'Cl 33 #15-18, Medellín', 'Lunes a Viernes 9am-5pm'),
('MAXPUPPIES', '900123048', 'Jurídica', 'Fernando Zapata Bedoya', 'Cra 22 #30-21, Medellín', 'Lunes a Sábado 8am-6pm'),
('LA VETE DE LUNA', '900123049', 'Natural', 'Luna Estrada Cifuentes', 'Cl 27 #14-17, Medellín', 'Lunes a Viernes 9am-5pm'),
('INTEGRALVET', '900123050', 'Jurídica', 'Julio César Arboleda', 'Cl 40 #18-23, Medellín', 'Lunes a Sábado 8am-7pm');

UPDATE centroVeterinario
SET tipoDePersona = 'Juridica'
WHERE tipoDePersona = 'Jurídica';


INSERT INTO contactosCentro (idCentroVeterinario, nombreContacto, cargo, telefono, correoElectronico) VALUES
(1, 'Laura Gómez', 'Recepcionista', '6041234567', 'recepcion@veterinariasanmartin.com'),
(1, 'Carlos Ramírez', 'Administrador', '3014567890', 'admin@veterinariasanmartin.com'),

(2, 'Andrea Torres', 'Recepcionista', '6047654321', 'recepcion@animalessaludables.com'),
(2, 'Julián Pérez', 'Gerente', '3029876543', 'gerencia@animalessaludables.com'),

(3, 'María Fernanda López', 'Médico Veterinario', '6042345678', 'veterinaria@clinicaveterinariamascotas.com'),
(3, 'Santiago Restrepo', 'Recepcionista', '3001122334', 'contacto@clinicaveterinariamascotas.com'),

(4, 'Paola Martínez', 'Recepcionista', '6048765432', 'info@vetmedellin.com'),
(4, 'Luis Hernández', 'Director', '3112233445', 'director@vetmedellin.com'),

(5, 'Diana Castaño', 'Recepcionista', '6043456789', 'citas@amigosanimales.com'),
(5, 'Felipe Rojas', 'Coordinador', '3123344556', 'coordinador@amigosanimales.com'),

(6, 'Carolina Salazar', 'Recepcionista', '6049876543', 'contacto@centroveterinariopalmas.com'),
(6, 'Jorge Gutiérrez', 'Administrador', '3134455667', 'admin@centroveterinariopalmas.com'),

(7, 'Valentina Mejía', 'Recepcionista', '6044567890', 'contacto@veterinariasanfrancisco.com'),
(7, 'Andrés Ospina', 'Gerente', '3145566778', 'gerente@veterinariasanfrancisco.com'),

(8, 'Claudia Jaramillo', 'Recepcionista', '6046543210', 'info@mascotasfelices.com'),
(8, 'Camilo Álvarez', 'Director', '3156677889', 'director@mascotasfelices.com'),

(9, 'Natalia Herrera', 'Recepcionista', '6045678901', 'recepcion@clinicaveterinariacentral.com'),
(9, 'Esteban Vélez', 'Administrador', '3167788990', 'admin@clinicaveterinariacentral.com'),

(10, 'Marcela Pineda', 'Recepcionista', '6047650987', 'contacto@veterinariadelrio.com'),
(10, 'Ricardo Montoya', 'Gerente', '3178899001', 'gerente@veterinariadelrio.com');

INSERT INTO examen (nombreExamen, tipoDeMuestra, estabilidad, estabilidadCentrifugada, tiempoDeReporte, laboratorioProceso) VALUES
('Cultivo 1 Oído', 'Hisopo de oído', '24h refrigerada', 'No aplica', '5 días hábiles', 'Microbiología'),
('Cultivo 2 Oídos', 'Hisopo de oído', '24h refrigerada', 'No aplica', '5 días hábiles', 'Microbiología'),
('Cultivo de otras muestras', 'Secreción / Tejido', '24h refrigerada', 'No aplica', '5-7 días hábiles', 'Microbiología'),
('Urocultivo', 'Orina', '12h refrigerada', 'No aplica', '3-5 días hábiles', 'Microbiología'),
('Coprocultivo', 'Materia fecal', '12h refrigerada', 'No aplica', '3-5 días hábiles', 'Microbiología'),
('Hemocultivo', 'Sangre', '6h ambiente', 'No aplica', '7-10 días hábiles', 'Microbiología'),
('Hemograma automatizado', 'Sangre EDTA', '24h refrigerada', '48h', '1 día hábil', 'Hematología'),
('Proteínas plasmáticas', 'Plasma', '48h refrigerada', '72h', '1 día hábil', 'Hematología'),
('Tiempo de Protrombina (TP)', 'Plasma citratado', '6h refrigerada', 'No aplica', '1 día hábil', 'Hematología'),
('Ácidos Biliares', 'Suero', '48h refrigerada', '72h', '2 días hábiles', 'Bioquímica'),
('Alanina aminotransferasa (ALT)', 'Suero', '48h refrigerada', '72h', '1 día hábil', 'Bioquímica'),
('Aspartato aminotransferasa (AST)', 'Suero', '48h refrigerada', '72h', '1 día hábil', 'Bioquímica'),
('Glucosa', 'Suero', '48h refrigerada', '72h', '1 día hábil', 'Bioquímica'),
('Creatinina', 'Suero', '48h refrigerada', '72h', '1 día hábil', 'Bioquímica'),
('Coprograma', 'Materia fecal', '12h refrigerada', 'No aplica', '1 día hábil', 'Parasitología'),
('Citoquímico de orina', 'Orina', '6h refrigerada', 'No aplica', '1 día hábil', 'Urianálisis'),
('Progesterona específica canina', 'Suero', '48h refrigerada', '72h', '2 días hábiles', 'Hormonales'),
('Tiroxina total (T4)', 'Suero', '48h refrigerada', '72h', '2 días hábiles', 'Hormonales');

INSERT INTO parametros (examen, nombreParametro, unidades, referenciaCaninos, referenciaFelinos, referenciaAviar, referenciaLagomorfo, referenciaBovino, referenciaEquino) VALUES
('Hemograma automatizado', 'Hematocrito', '%', '37-55', '30-45', NULL, NULL, NULL, NULL),
('Hemograma automatizado', 'Hemoglobina', 'g/dL', '12-18', '9-15', NULL, NULL, NULL, NULL),
('Hemograma automatizado', 'Leucocitos totales', 'x10^9/L', '6-17', '5-18', NULL, NULL, NULL, NULL),
('Hemograma automatizado', 'Plaquetas', 'x10^9/L', '200-500', '300-800', NULL, NULL, NULL, NULL),

('Proteínas plasmáticas', 'Proteínas totales', 'g/dL', '5.4-7.1', '5.6-7.4', NULL, NULL, '6.5-8.5', '6.0-7.9'),

('Tiempo de Protrombina (TP)', 'TP', 'segundos', '6-8', '7-9', NULL, NULL, NULL, NULL),
('Tiempo Parcial de Tromboplastina (TPT)', 'TPT', 'segundos', '12-16', '13-18', NULL, NULL, NULL, NULL),

('Ácidos Biliares', 'Ácidos Biliares', 'µmol/L', '< 10', '< 10', NULL, NULL, NULL, NULL),

('Alanina aminotransferasa (ALT)', 'ALT', 'U/L', '10-125', '25-97', NULL, NULL, NULL, NULL),
('Aspartato aminotransferasa (AST)', 'AST', 'U/L', '15-66', '15-66', NULL, NULL, NULL, NULL),
('Glucosa', 'Glucosa', 'mg/dL', '75-120', '70-120', NULL, NULL, NULL, NULL),
('Creatinina', 'Creatinina', 'mg/dL', '0.5-1.6', '0.8-2.0', NULL, NULL, '0.6-1.2', '0.9-1.7'),

('Coprograma', 'Huevos helmintos', 'Presencia/ausencia', NULL, NULL, NULL, NULL, NULL, NULL),
('Coprograma', 'Quistes protozoarios', 'Presencia/ausencia', NULL, NULL, NULL, NULL, NULL, NULL),

('Citoquímico de orina', 'pH', 'Unidades', '5.5-7.0', '6.0-7.5', NULL, NULL, NULL, NULL),
('Citoquímico de orina', 'Proteínas', 'mg/dL', '<30', '<30', NULL, NULL, NULL, NULL),
('Citoquímico de orina', 'Glucosa', 'mg/dL', '0', '0', NULL, NULL, NULL, NULL),

('Progesterona específica canina', 'Progesterona', 'ng/mL', 'Dependiente fase estral', NULL, NULL, NULL, NULL, NULL),
('Tiroxina total (T4)', 'T4 total', 'µg/dL', '1.0-4.0', '0.8-4.0', NULL, NULL, NULL, NULL);

--hlg
INSERT INTO examenParametros VALUES (7, 1);
INSERT INTO examenParametros VALUES (7, 2);
INSERT INTO examenParametros VALUES (7, 3);
INSERT INTO examenParametros VALUES (7, 4);

-- PP
INSERT INTO examenParametros VALUES (8, 5);

-- TP
INSERT INTO examenParametros VALUES (9, 6);

-- TPT
INSERT INTO examenParametros VALUES (NULL, 7); 
-- Ácidos Biliares
INSERT INTO examenParametros VALUES (10, 8);

-- ALT
INSERT INTO examenParametros VALUES (11, 9);

-- AST
INSERT INTO examenParametros VALUES (12, 10);

-- Glucosa
INSERT INTO examenParametros VALUES (13, 11);

-- Creatinina
INSERT INTO examenParametros VALUES (14, 12);

-- Coprograma
INSERT INTO examenParametros VALUES (15, 13);
INSERT INTO examenParametros VALUES (15, 14);

-- Citoquímico de orina
INSERT INTO examenParametros VALUES (16, 15);
INSERT INTO examenParametros VALUES (16, 16);
INSERT INTO examenParametros VALUES (16, 17);

-- Progesterona específica canina
INSERT INTO examenParametros VALUES (17, 18);

-- Tiroxina total (T4)
INSERT INTO examenParametros VALUES (18, 19);

INSERT INTO examenParametros (idExamen, idParametro, nombreParametro, unidad, valorReferencia)
VALUES
(7, 1, 'Glucosa', 'mg/dL', '70-110'),
(7, 2, 'Hemoglobina', 'g/dL', '12-16'),
(7, 3, 'Leucocitos', 'x10^3/µL', '4-10'),
(13, 11, 'Parámetro X', 'mg/dL', '10-100'),
(6, 6, 'Cultivo bacteriano', 'Resultado', 'Negativo'),
(16, 15, 'pH', '', '5.5-7.5'),
(16, 16, 'Proteínas', 'mg/dL', '0-30'),
(18, 19, 'Creatinina', 'mg/dL', '0.5-1.5');


INSERT INTO examen (nombreExamen, tipoDeMuestra, estabilidad, estabilidadCentrifugada, tiempoDeReporte, laboratorioProceso)
VALUES ('Tiempo Parcial de Tromboplastina (TPT)', 'Plasma citratado', '24h refrigerada', '72h', '1 día hábil', 'Hematología');

INSERT INTO examenParametros VALUES (19, 7); 
 
 --PRUEBO LOS CAMBIOS (comentario por CM)
SELECT e.idExamen, p.idParametro
FROM examen e
INNER JOIN parametros p ON e.nombreExamen = p.examen;

INSERT INTO pacientes (nombrePaciente, idCentroVeterinario, historiaClinica, medicoVeterinario, especie, idRaza, edadEnAnios, propietario, observaciones, urgenciaVital)
VALUES
('Max', 1, 'HC001', 'Dr. Juan Pérez', 'Canino', 1, 5, 'Carlos Gómez', 'Paciente en buen estado', 'No'),
('Luna', 2, 'HC002', 'Dra. Ana Ruiz', 'Felino', 21, 3, 'María López', 'Control rutinario', 'No'),
('Rocky', 3, 'HC003', 'Dr. Andrés Salazar', 'Canino', 10, 2, 'Pedro Ramírez', 'Posible anemia', 'Sí'),
('Milo', 1, 'HC004', 'Dra. Laura Sánchez', 'Felino', 25, 4, 'Jorge Torres', 'Consulta por vómitos', 'No'),
('Bella', 2, 'HC005', 'Dr. Felipe Martínez', 'Canino', 5, 7, 'Carolina Rivas', 'Chequeo general', 'No');

INSERT INTO pacienteExamen (codigoPaciente, idExamen, fechaToma, observaciones)
VALUES
(1, 7, '2025-09-20 09:00:00', 'Muestra obtenida sin complicaciones'),
(1, 8, '2025-09-20 09:30:00', 'Proteínas plasmáticas en control'),
(2, 13, '2025-09-21 10:00:00', 'Glucosa por sospecha de diabetes'),
(3, 6, '2025-09-21 11:00:00', 'Hemocultivo por fiebre'),
(4, 16, '2025-09-22 08:30:00', 'Citoquímico por infección urinaria'),
(5, 18, '2025-09-22 09:00:00', 'Evaluación hormonal T4 total');

INSERT INTO resultados (codigoPaciente, idExamen, idParametro, valorResultado, fechaResultado)
VALUES
(1, 7, 1, '42', '2025-09-21'),
(1, 7, 2, '14', '2025-09-21'),
(1, 7, 3, '8', '2025-09-21'),
(2, 13, 11, '95', '2025-09-21'),
(4, 16, 15, '6.2', '2025-09-21'),
(4, 16, 16, '20', '2025-09-21'),
(5, 18, 19, '2.5', '2025-09-21');


SELECT 
    pac.nombrePaciente,
    pac.propietario,
    ex.nombreExamen,
    par.nombreParametro,
    res.valorResultado
FROM pacientes pac
INNER JOIN resultados res
    ON pac.codigoPaciente = res.codigoPaciente
INNER JOIN examen ex
    ON res.idExamen = ex.idExamen
INNER JOIN parametros par
    ON res.idParametro = par.idParametro;

 SELECT*
 FROM parametros

 SELECT nombreCentroVeterinario, idCentroVeterinario, nit
 FROM centroVeterinario
 WHERE nombreCentroVeterinario= 'Aquavet'
 

 SELECT nombrePaciente, edadEnAnios
 FROM pacientes
 WHERE edadEnAnios >5

SELECT AVG (edadEnAnios)
FROM pacientes

SELECT MIN (edadEnAnios)
FROM pacientes

SELECT MAX (edadEnAnios)
FROM pacientes

SELECT nombreExamen,nombrePaciente, edadEnAnios
FROM pacientes
INNER JOIN examen
ON edadEnAnios >5

SELECT p.nombrePaciente, p.edadEnAnios
FROM pacientes p
WHERE nombrePaciente='Bella'



SELECT p.edadEnAnios, v.horarioAtencion
FROM pacientes p
INNER JOIN centroVeterinario v
ON p.idCentroVeterinario=v.idCentroVeterinario


CREATE PROCEDURE usp_centroDireccion
AS
BEGIN
SET NOCOUNT ON;
SELECT 
	CONCAT (nombreCentroVeterinario,': ', direccion) AS centroDireccion
FROM centroVeterinario;
END

EXEC usp_centroDireccion

SELECT*
FROM centroVeterinario