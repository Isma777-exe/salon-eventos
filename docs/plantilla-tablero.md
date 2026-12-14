# Plantilla de proyecto para estudiantes (SIS-0321)
## 1. Tablero plantilla

- Tablero del Proyecto: **https://trello.com/b/qO8xsmJQ/sis0321-machaca-p-12-trello**
- Tablero Plantilla (referencia): **https://trello.com/b/4dHdW9v0/plantilla-proyecto-mipyme-sis-0321**


## 2. Estructura del tablero

| Lista | Uso |
| --- | --- |
| **Por Hacer** | Todo lo que falta, priorizado |
| **En Curso** | Lo que se está trabajando ahora |
| **En Revisión** | Listo, pendiente de revisión del equipo o del docente |
| **Hecho** | Cumple todos los criterios de aceptación |

Regla práctica: máximo **2 tarjetas en En Curso** por persona.

## 3. Etiquetas y colores

| Etiqueta | Color | Se usa para |
| --- | --- | --- |
| **Backend** | Azul | Endpoints, servicios y validaciones |
| **Domain** | Morado | Entidades y reglas de negocio |
| **Database** | Naranja | Esquema, consultas y migraciones |
| **Docs** | Verde | README, UML, informe y presentación |
| **Setup** | Amarillo | Configuración inicial y repositorio |
| **Testing** | Celeste | Pruebas unitarias y de integración |
| **DevOps** | Lima | Docker, CI/CD, despliegue y demo |
| **Bug Fix** | Rojo | Corrección de errores |

Toda tarjeta debe tener **al menos una etiqueta**.

## 4. Cómo escribir una tarjeta

Usa siempre esta estructura en la descripción:

```markdown
## Objetivo
¿Qué se quiere lograr y para qué?

## Criterios de aceptación
- Condición verificable 1
- Condición verificable 2
- Condición verificable 3

## Entregable
- Archivo, endpoint, documento o demo que lo evidencia.
```

Una tarjeta debe ser una **tarea verificable**, no un tema general. Si una tarjeta tiene más de 3 o 4 días de trabajo, divídela.

## 5. Flujo de trabajo

1. La tarjeta está en **Por Hacer** con objetivo y criterios claros.
2. Al empezar, se mueve a **En Curso** y se asigna a una persona.
3. Al terminar, se mueve a **En Revisión** con un comentario que indique qué se hizo y dónde verlo.
4. Otro integrante revisa los criterios de aceptación.
5. Si cumple, se mueve a **Hecho**. Si no, vuelve a **En Curso** con un comentario.

## 6. Definición de terminado (Definition of Done)

Una tarjeta se considera terminada cuando:

- Cumple todos los criterios de aceptación.
- El código compila y el proyecto arranca desde cero.
- No rompe otras funcionalidades.
- Está documentada o tiene un ejemplo de uso.
- Tiene pruebas cuando corresponde.
- Otro integrante del equipo pudo verificarla.
- El cambio está subido al repositorio.

## 7. Evidencias que deben quedar en Trello

- Tarjetas con descripción y criterios de aceptación.
- Comentarios con el avance y los enlaces a commits o archivos.
- Tarjetas en **Hecho** que realmente cumplan los criterios.
- Uso coherente de etiquetas.
- Checkboxes marcados en las tarjetas que los tengan.