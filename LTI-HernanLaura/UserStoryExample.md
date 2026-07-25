# Título: Búsqueda inteligente de cursos con sugerencias

## Historia de Usuario:
Como estudiante de la plataforma de e-learning,
quiero buscar cursos por palabra clave y recibir sugerencias relevantes mientras escribo,
para que pueda encontrar rápidamente el curso que necesito sin navegar por todo el catálogo.

## Criterios de Aceptación (formato BDD):
Dado que estoy en la página principal, cuando escribo al menos 3 caracteres en el buscador, entonces aparecen sugerencias de cursos en tiempo real (máximo 500ms).
Dado que veo los resultados de búsqueda, cuando hago clic en un curso, entonces navego a la página de detalle del curso.
Dado que busco un término que no coincide con ningún curso, cuando se muestran los resultados, entonces veo un mensaje de "Sin resultados" con cursos sugeridos por categoría.

## Notas Adicionales:
El buscador debe soportar búsqueda por título, descripción e instructor.
Considerar integración con algún servicio de búsqueda como Algolia o ElasticSearch.
Accesibilidad: el componente debe ser navegable con teclado.

## Historias de Usuario Relacionadas:
US-045: Filtrado de cursos por categoría
US-052: Página de detalle del curso

## Evaluación INVEST:
✅ Independent: No depende de otras historias para funcionar.
✅ Negotiable: La implementación (Algolia vs ElasticSearch) es negociable.
✅ Valuable: Mejora directamente la experiencia de descubrimiento del usuario.
✅ Estimable: Alcance claro, el equipo puede estimar con confianza.
✅ Small: Completable en un sprint.
✅ Testable: Criterios de aceptación claros y medibles (500ms, navegación, mensaje).