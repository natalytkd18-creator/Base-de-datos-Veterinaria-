USE veterinaria 

INSERT INTO propietarios (nombre, telefono, email) VALUES
('Ana López',       '55-1234-5678', 'ana.lopez@mail.com'),
('Carlos Pérez',    '55-2345-6789', 'carlos.perez@mail.com'),
('María Hernández', '55-3456-7890', 'maria.hdz@mail.com'),
('Jorge Ramírez',   '55-4567-8901', 'jorge.ramirez@mail.com'),
('Lucía Torres',    '55-5678-9012', 'lucia.torres@mail.com');

INSERT INTO mascotas (nombre, especie, raza, edad, id_propietario) VALUES
('Firulais', 'Perro', 'Labrador',        5, 1),
('Michi',    'Gato',  'Siamés',          3, 1), 
('Rocky',    'Perro', 'Bulldog Francés', 2, 2),
('Luna',     'Gato',  'Persa',           7, 3),
('Kiwi',     'Ave',   'Perico',          1, 4),
('Toby',     'Perro', 'Chihuahua',       4, 5); 

INSERT INTO consultas (fecha, motivo, costo, id_mascota) VALUES
('2026-09-03', 'Vacunación anual',          250.00, 1),
('2026-10-15', 'Cirugía de rodilla',       2800.00, 1),
('2026-09-20', 'Desparasitación',           180.00, 2),
('2026-10-02', 'Problemas respiratorios',   650.00, 3),
('2026-11-05', 'Limpieza dental',           900.00, 4),
('2026-11-12', 'Revisión de plumaje',       300.00, 5),
('2026-11-20', 'Consulta general',          350.00, 4);