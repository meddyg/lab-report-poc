// ==============================================================================================================
// Instance: Ejemplo de Paciente para Resultados de Laboratorio
// Basado en: CRPatientLaboratoryResult
// ==============================================================================================================

Instance: PatientLaboratoryResultExample
InstanceOf: CRPatientLaboratoryResult
Title: "Paciente para Resultados de Laboratorio"
Description: "Ejemplo de un recurso Patient para representación de PoC resultados de laboratorio."
Usage: #example
* insert VersionedExampleProfile(cr-patient-laboratory-result)

* language = #es
* text.status = #generated
* text.div = "<div xmlns='http://www.w3.org/1999/xhtml' lang='es' xml:lang='es'><p>Paciente de referencia para ejemplos de resultados de laboratorio.</p></div>"
* identifier
  * use = #official
  * type = https://hl7.or.cr/fhir/terminology/CodeSystem/cr-tipo-identificacion#cedula-nacional "Cédula Nacional"
  * system = "https://hl7.or.cr/fhir/sid/cedula-nacional"
  * value = "123456789"

* name
  * use = #official
  * given[0] = "Esteba"         // primerNombre (obligatorio)
  * given[1] = "Francisco"      // segundoNombre (opcional)
  * family = "Alvarado de la O" // apellidos en el orden del documento
  * family.extension[primerApellido].extension[valor].valueString = "Alvarado"
  * family.extension[segundoApellido].extension[valor].valueString = "de la O"

* birthDate = "1980-05-15"

* gender = #male
* extension[sexoAlNacer].extension[type].valueCodeableConcept = $loinc#76689-9
* extension[sexoAlNacer].extension[value].valueCodeableConcept = http://hl7.org/fhir/administrative-gender#male
