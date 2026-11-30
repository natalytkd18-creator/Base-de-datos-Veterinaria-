 USE veterinaria
 
--- Todas las mascotas con su dueño y teléfono

SELECT m.nombre   AS mascota,
       m.especie,
       m.raza,
       p.nombre   AS propietario,
       p.telefono
FROM mascotas m
INNER JOIN propietarios p ON p.id_propietario = m.id_propietario
ORDER BY m.nombre;


--  consultas costosas (> $300), de la más cara a la más barata

SELECT c.fecha,
       m.nombre AS mascota,
       c.motivo,
       c.costo
FROM consultas c
INNER JOIN mascotas m ON m.id_mascota = c.id_mascota
WHERE c.costo > 300
ORDER BY c.costo DESC;


--  resumen por mascota 

SELECT m.nombre                      AS mascota,
       p.nombre                      AS propietario,
       COUNT(c.id_consulta)          AS total_visitas,
       COALESCE(SUM(c.costo), 0.00)  AS gasto_acumulado
FROM mascotas m
INNER JOIN propietarios p ON p.id_propietario = m.id_propietario
LEFT JOIN consultas c     ON c.id_mascota     = m.id_mascota
GROUP BY m.id_mascota, m.nombre, p.nombre
ORDER BY gasto_acumulado DESC;
