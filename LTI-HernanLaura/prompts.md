# Prompts

## 1. Generate UserStoryTemplate.md

```
generate a UserStoryTemplate.md based on @UserStoryExample.md , it should comply with INVEST and use BDD format for the Acceptance Criteria
```

## 2. Create the user-story-generation skill

```
/skill-creator:skill-creator for the following prompt (create it in english): Actúa como un Product Owner senior con experiencia en metodologías ágiles.

A partir del lti-system-design.md, genera User Stories para el caso de uso pasado por argumentos.
Las historias deben cumplir los criterios INVEST y los criterios de aceptacion deben ser en formato BDD.
Utiliza la plantilla de UserStoryTemplate.md como template.

Después de generar las historias, sugiere un orden de priorización y justifica tu decisión.

Las historias se deben crear en ingles en el archivo LTI-HernanLaura/UserStories-HernanLaura.md.
Puedes crear varias historias para el mismo caso de uso.
```

## 3. The skill should check the system-architecture.mermaid file

```
add to the skill that it should check the @LTI-HernanLaura/system-architecture.mermaid file
```

## 4. Generate User Stories for UC1

```
/generate-user-stories UC1
```
