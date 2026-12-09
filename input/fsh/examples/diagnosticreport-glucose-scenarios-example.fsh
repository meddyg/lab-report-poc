Instance: DiagnosticReportGlucoseFastingExample
InstanceOf: CRDiagnosticReportLaboratoryResult
Title: "DiagnosticReport Laboratorio - Glucosa en Ayunas"
Description: "Ejemplo de recurso DiagnosticReport para resultado de laboratorio de glucosa en ayunas (LOINC 1558-6)"
Usage: #example
* insert VersionedExampleProfile(cr-diagnostic-report-laboratory-result)

* status = #final
* category = $v2-0074#LAB
* code = $loinc#1558-6
* subject = Reference(PatientLaboratoryResultExample)
* performer[0] = Reference(OrganizationHospitalMexicoLabExample)
* specimen = Reference(SpecimenGlucoseFastingExample)
* result[0].reference = "https://hl7.or.cr/fhir/labresult/Observation/ObservationGlucoseFastingExample"
* effectiveDateTime = "2024-05-20T08:00:00-06:00"
* issued = "2024-05-20T09:00:00-06:00"
