Instance: BundleGlucoseFastingExample
InstanceOf: CRBundleLaboratoryResult
Title: "Bundle Laboratorio - Glucosa en Ayunas"
Description: "Ejemplo de Bundle document para intercambio de resultado de laboratorio de glucosa en ayunas"
Usage: #example
* insert VersionedExampleProfile(cr-bundle-laboratory-result)

* type = #document
// Identificador UUID propio de esta versión del Bundle, conforme a CRBundleDocumento.
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:00000000-0000-4000-8000-000000000001"
* meta.security[0] = http://terminology.hl7.org/CodeSystem/v3-Confidentiality#N
* timestamp = "2024-05-20T09:00:00-06:00"

* entry[composicion].fullUrl = "https://hl7.or.cr/fhir/labresult/Composition/CompositionGlucoseFastingExample"
* entry[composicion].resource = CompositionGlucoseFastingExample

* entry[diagnosticReport].fullUrl = "https://hl7.or.cr/fhir/labresult/DiagnosticReport/DiagnosticReportGlucoseFastingExample"
* entry[diagnosticReport].resource = DiagnosticReportGlucoseFastingExample

* entry[observation].fullUrl = "https://hl7.or.cr/fhir/labresult/Observation/ObservationGlucoseFastingExample"
* entry[observation].resource = ObservationGlucoseFastingExample

* entry[specimen].fullUrl = "https://hl7.or.cr/fhir/labresult/Specimen/SpecimenGlucoseFastingExample"
* entry[specimen].resource = SpecimenGlucoseFastingExample

* entry[patient].fullUrl = "https://hl7.or.cr/fhir/labresult/Patient/PatientLaboratoryResultExample"
* entry[patient].resource = PatientLaboratoryResultExample

* entry[organization][0].fullUrl = "https://hl7.or.cr/fhir/labresult/Organization/OrganizationHospitalMexicoLabExample"
* entry[organization][0].resource = OrganizationHospitalMexicoLabExample

* entry[organization][1].fullUrl = "https://hl7.or.cr/fhir/labresult/Organization/OrganizationHospitalMexicoExample"
* entry[organization][1].resource = OrganizationHospitalMexicoExample

* entry[organization][2].fullUrl = "https://hl7.or.cr/fhir/labresult/Organization/OrganizationCCSSExample"
* entry[organization][2].resource = OrganizationCCSSExample

* entry[practitioner].fullUrl = "https://hl7.or.cr/fhir/labresult/Practitioner/PractitionerLaboratoryResultExample"
* entry[practitioner].resource = PractitionerLaboratoryResultExample
* entry[practitionerRole].fullUrl = "https://hl7.or.cr/fhir/labresult/PractitionerRole/PractitionerRoleHospitalMexicoLabExample"
* entry[practitionerRole].resource = PractitionerRoleHospitalMexicoLabExample
