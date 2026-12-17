-- Elimina los cargos vacantes "de más" en Secretaría y en Unidad de Pleno.
--
-- El cupo vacante de Secretaría se había dejado (ver migración anterior)
-- porque en ese momento Roxana Camus Argaluza no se veía ahí al estar con
-- un cargo transitorio vigente en otro tribunal. Ahora ella ya es la
-- titular confirmada en Secretaría, así que ese cupo adicional sobra. El
-- de Unidad de Pleno se elimina por el mismo motivo: un cargo vacante que
-- ya no corresponde.
--
-- Antes de borrar nada, revisa con esta consulta que coincida exactamente
-- con los dos cupos que quieres eliminar (y nada más):
--
--   select id, nombre, unidad, vacante from personas
--   where seccion = 'corte' and vacante = true
--     and unidad in ('Secretaría', 'Unidad de Pleno');
--
-- El delete de abajo está acotado a filas vacante=true con nombre exacto
-- "(Cargo vacante)" en esas dos unidades, así que no toca a ninguna
-- persona real aunque comparta unidad.
--
-- Ejecutar una sola vez en el Editor SQL de Supabase. Es seguro volver a
-- ejecutar este archivo completo: si ya no quedan esos cupos vacantes, no
-- hace nada.

with eliminados as (
  delete from personas
  where seccion = 'corte'
    and vacante = true
    and nombre = '(Cargo vacante)'
    and unidad in ('Secretaría', 'Unidad de Pleno')
  returning id, unidad
)
insert into cambios (tipo, entidad, detalle)
select 'persona_eliminada', '(Cargo vacante)', 'Cargo vacante de más eliminado en ' || unidad
from eliminados;
