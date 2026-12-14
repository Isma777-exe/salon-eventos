# Salón de eventos — control de aforo

P-12 · Ismael Machaca Machaca

**Pregunta base:** ¿Qué salones requieren HOY control de acceso por proximidad al aforo?

**Objetivo de producto:** el administrador del salón sabe qué ambientes superaron el porcentaje de aviso, usando los registros de ingreso y salida en una sola base relacional.

## Conceptos del dominio

| Elemento | Instanciación |
| --- | --- |
| Maestro | salón(id, nombre, capacidad, pct_aviso) |
| Evento | acceso(tipo INGRESO/SALIDA, cantidad) |
| Saldo derivado | ocupación = Σ ingresos − Σ salidas; pct = ocupación / capacidad × 100 |
| Regla de Rechazo | ingreso que lleve la ocupación por encima de la capacidad |
| Umbral Configurable | pct_aviso |
| Alerta estricta (exceso) | pct > pct_aviso |
| Brecha | pct − pct_aviso (puntos porcentuales) |
| Panel + Resumen | lista ordenada por brecha + total del dia |

**Dataset dorado:** Salón A 90 % (aviso 80) → alerta, brecha 10 · Salón B 80 % (aviso 80) → sin alerta, igualdad · Salón C 95 % (aviso NULL) → sin alerta.

**Resumen esperado:** 1 salón en alerta · brecha total 10 puntos porcentuales.
