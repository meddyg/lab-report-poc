# Resultados de Laboratorio de Costa Rica — HL7 FHIR R5 (borrador nacional, sector privado)

Guía de implementación `hl7.fhir.cr.labresult` (canónica `https://hl7.or.cr/fhir/labresult`). Define los perfiles,
extensiones, terminologías y ejemplos para el intercambio de resultados de
laboratorio clínico, con firma digital JAdES a través de GAUDÍ.

## Cómo compilar

Las guías se compilan dentro del contenedor compartido `igs-fhir-r5`, desde `/igs`, con
el único orquestador del directorio:

```bash
docker exec -it igs-fhir-r5 bash -lc 'cd /igs && ./_build.sh'
```

Sin selector compila todas las guías secuencialmente. Para compilar una guía y sus
dependencias locales, usa `terminology`, `core`, `imagingreport`, `ph4h` o
`laboratory-results`; por ejemplo:

```bash
docker exec -it igs-fhir-r5 bash -lc 'cd /igs && ./_build.sh laboratory-results'
```

El script muestra la versión de SUSHI instalada en el contenedor. Los utilitarios de
generación y validación viven fuera de los repositorios de las IG, en `build-scripts/`.
No ejecutes varias compilaciones simultáneas: comparten la caché de paquetes FHIR.

## Estructura

```
input/fsh/profiles/        perfiles de Bundle, Composition, DiagnosticReport, Observation y demás
input/fsh/extensions/      extensiones propias
input/fsh/terminologies/   ValueSets, CodeSystems y NamingSystems
input/fsh/examples/        instancias de ejemplo
input/fsh/logicals/        modelos lógicos de la captura
input/pagecontent/         páginas narrativas de la guía
```

## Alineamiento con las guías nacionales

Los perfiles del caso de uso derivan de los perfiles correspondientes de CR Core: por ejemplo,
`CRPatientLaboratoryResult` deriva de `CRPatient` y `CRObservationLaboratoryResult` deriva de
`CRObservation`. Las restricciones nacionales heredadas se conservan; esta guía solo agrega las
reglas que necesita el intercambio de resultados de laboratorio. Los ejemplos también usan los
ValueSets y sistemas de identificación nacionales para pacientes, profesionales, organizaciones,
auditoría y procedencia.

La terminología local se limita a conceptos propios del dominio de laboratorio o del PoC, como
pruebas y métodos analíticos, y al identificador del reporte del proveedor. El ValueSet local de
tipo documental especializa el documento de laboratorio porque el ValueSet nacional actual no
incluye todavía el código LOINC `11502-2` utilizado por este caso de uso.

## Páginas que conviene leer antes de implementar

- **Alcance de la firma digital** (`input/pagecontent/alcance-de-la-firma.md`) —
  qué protege exactamente la firma de GAUDÍ y qué no, medido contra el validador de
  producción, y por qué el documento se perfila como se perfila. Hay campos del
  `Bundle` que parecen protegidos y no lo están.
- **Sellado y firma con GAUDÍ** (`input/pagecontent/gaudi-sealing.md`) — la
  estructura de un documento firmable.
- **Seguridad y trazabilidad** — el modelo de `Provenance` y `AuditEvent`.

## Estado del QA

La revisión actualizó dependencias, perfiles, terminología y ejemplos. Debe compilarse
de nuevo antes de registrar resultados de QA para esta versión.
