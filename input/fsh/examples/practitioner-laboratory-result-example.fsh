// ==============================================================================================================
// Instance: Ejemplo de Profesional de Salud para Resultados de Laboratorio
// Basado en: CRPractitionerLaboratoryResult
// ==============================================================================================================

Instance: PractitionerLaboratoryResultExample
InstanceOf: CRPractitionerLaboratoryResult
Title: "Profesional de Salud para Resultados de Laboratorio"
Description: "Ejemplo de un recurso Practitioner para representación de PoC resultados de laboratorio."
Usage: #example
* insert VersionedExampleProfile(cr-practitioner-laboratory-result)

* language = #es
* text.status = #generated
* text.div = "<div xmlns='http://www.w3.org/1999/xhtml' lang='es' xml:lang='es'><p>Profesional de salud responsable de la validación y reporte de laboratorio.</p></div>"
* identifier
  * use = #official
  * type = https://hl7.or.cr/fhir/terminology/CodeSystem/cr-tipo-identificacion#cedula-nacional "Cédula Nacional"
  * system = "https://hl7.or.cr/fhir/sid/cedula-nacional"
  * value = "123456789"
* identifier[+].use = #official
* identifier[=].type = https://hl7.or.cr/fhir/terminology/CodeSystem/cr-tipo-identificacion#codigo-colegiado "Código de colegiado"
* identifier[=].system = "https://hl7.or.cr/fhir/sid/colegiado/cmc"
* identifier[=].value = "123456"

* name
  * use = #official
  * given[0] = "María"          // primerNombre (obligatorio)
  * given[1] = "José"           // segundoNombre (opcional)
  * family = "Ramírez López" // apellidos en el orden del documento
  * family.extension[primerApellido].extension[valor].valueString = "Ramírez"
  * family.extension[segundoApellido].extension[valor].valueString = "López"

* gender = #female
* active = true
* qualification[colegiatura].code = https://hl7.or.cr/fhir/terminology/CodeSystem/cr-profesion-salud#medicina "Medicina"
* qualification[colegiatura].identifier.system = "https://hl7.or.cr/fhir/sid/colegiado/cmc"
* qualification[colegiatura].identifier.value = "123456"
* qualification[colegiatura].period.start = "2010-01-01"
* qualification[colegiatura].issuer = Reference(OrganizationColegioMedicosExample)
* extension[sexoAlNacer].extension[type].valueCodeableConcept = $loinc#76689-9
* extension[sexoAlNacer].extension[value].valueCodeableConcept = http://hl7.org/fhir/administrative-gender#female
