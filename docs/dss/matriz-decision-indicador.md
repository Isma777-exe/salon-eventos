# Matriz decisión–indicador–fuente (el corazón del apoyo a decisiones)

| # | Decisión | Frecuencia | Responsable | Indicador | Fórmula | Fuente |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | ¿Qué salones requieren supervicion de aforo HOY? | Diario + Instante | Administrador del salon | Salones con alerta de aforo | `count(*) WHERE pct_aviso IS NOT NULL AND pct > pct_aviso` | v_alertas_aforo |
| 2 | ¿A quién atender primero y cuánto     se superó el aviso? | Diaria + Instante | Administrador del salon| Brecha de aforo  | `pct − pct_aviso / ORDER BY brecha DESC ` | v_alertas_aforo |
| 3 | ¿Cuántos pueden entrar todavía a este salón?| Diario (Cierre) | Administrador del salon | Cupo disponible | `capacidad − ocupacion`, rechazar si `cantidad > cupo` | v_ocupacion |
| 4 | ¿Qué salón ampliar, subdividir o reprogramar? | Semanal | Gerencia | Afluencia | `SUM(cantidad) WHERE tipo='INGRESO' AND fecha ∈ periodo` | acceso |