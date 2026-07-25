# User Stories Best Practices

## 1. Cómo crear buenas User Stories
### Enfocarse en el usuario:
Las user stories deben estar escritas desde la perspectiva del usuario final, no desde la perspectiva interna de la organización.
Utilizar personajes o "personas" para entender mejor las necesidades y objetivos de los usuarios.

### Mantener un formato simple y conciso:
Seguir el formato estándar: "Como [tipo de usuario], quiero [realizar una acción] para [obtener un beneficio]".
Evitar detalles técnicos o instrucciones de implementación.
Mantener las historias lo suficientemente pequeñas y entregables en un sprint.

### Priorizar y estimar:
Priorizar las historias de usuario en función de su valor para el negocio y el usuario.
Estimar el esfuerzo requerido para implementar cada historia.

### Fomentar la colaboración:
Escribir las historias de usuario de manera colaborativa con el equipo de desarrollo.
Usar las historias de usuario como punto de partida para conversaciones más profundas.

### Incluir criterios de aceptación:
Definir claramente los criterios que deben cumplirse para considerar una historia "terminada".
Evitar centrarse en cómo se construirá la funcionalidad.

### Mantener las historias actualizadas:
Estar preparado para evolucionar y refinar las historias a medida que el proyecto avanza.
Utilizar técnicas como el User Story Mapping para organizar y priorizar las historias.

## 2. Criterios INVEST
Un framework esencial para evaluar si una User Story está bien definida es INVEST, un acrónimo creado por Bill Wake en 2003 que todo equipo ágil profesional utiliza como checklist durante el refinamiento del backlog.

I — Independent (Independiente)
Cada historia debe poder desarrollarse y entregarse sin depender de otras historias. Esto permite flexibilidad en la priorización y planificación del sprint. Si dos historias están muy acopladas, considera combinarlas o reescribirlas.

N — Negotiable (Negociable)
La historia no es un contrato rígido, sino una invitación a la conversación. Los detalles de implementación se negocian entre el Product Owner y el equipo durante el refinamiento. Este criterio conecta directamente con las 3 Cs de Ron Jeffries: Card (la historia escrita), Conversation (el diálogo del equipo) y Confirmation (los criterios de aceptación).

V — Valuable (Valiosa)
Cada historia debe entregar valor claro al usuario final o al negocio. Si no puedes explicar por qué importa, probablemente no debería estar en el sprint. El valor debe ser externo y visible para el usuario, no un beneficio técnico interno.

E — Estimable (Estimable)
El equipo debe poder estimar el esfuerzo necesario con razonable confianza. Si una historia es demasiado vaga para estimar, necesita más conversación o descomposición. Nota: Bill Wake ha comentado que si pudiera replantear INVEST hoy, cambiaría la "E" por "External" (valor externo visible), ya que la estimación es el criterio más sobreexplotado.

S — Small (Pequeña)
Debe ser lo suficientemente pequeña para completarse dentro de un sprint (idealmente 3-4 días de trabajo total). Las historias grandes (épicas disfrazadas) se deben dividir en slices verticales que atraviesen todas las capas de la arquitectura — como cortar una rebanada de pastel que incluya todas las capas, en lugar de cortar solo la capa superior.

T — Testable (Testable)
Debe ser posible definir criterios de aceptación claros que permitan verificar si la historia se ha completado correctamente. Si no puedes escribir criterios de aceptación inmediatamente, la historia necesita más refinamiento.
