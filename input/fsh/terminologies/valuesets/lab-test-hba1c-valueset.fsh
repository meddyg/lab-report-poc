// ==============================================================================================================
// ValueSet: Códigos LOINC para Pruebas de Laboratorio
// ==============================================================================================================

ValueSet: LabTestLaboratoryCodesSet
Id: lab-test-codes
Title: "Códigos de Pruebas de Laboratorio"
Description: "Conjunto de valores que define los códigos LOINC válidos para pruebas de laboratorio incluidas en este PoC, como hemoglobina y glucosa en ayunas."

* ^url = "https://hl7.or.cr/fhir/labresult/ValueSet/lab-test-codes"
* ^version = "0.1.0"
* ^status = #draft
* ^experimental = true
* ^publisher = "Iniciativa HL7 Costa Rica"

* $loinc#718-7 "Hemoglobin [Mass/volume] in Blood"
* $loinc#4548-4 "Hemoglobin A1c/Hemoglobin.total in Blood"
* $loinc#17856-6 "Hemoglobin A1c/Hemoglobin.total in Blood by HPLC"
* $loinc#1558-6 "Fasting glucose [Mass/volume] in Serum or Plasma"
