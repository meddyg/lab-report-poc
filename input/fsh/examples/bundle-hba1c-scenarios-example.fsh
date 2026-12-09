// ==============================================================================================================
// Instances: Ejemplos de Bundle document HbA1c por escenario
// ==============================================================================================================

Instance: BundleHbA1cTamizajeEBAISExample
InstanceOf: CRBundleLaboratoryResult
Title: "Bundle Laboratorio - Tamizaje EBAIS (HbA1c)"
Description: "Ejemplo de Bundle document para intercambio de resultado HbA1c en escenario de tamizaje desde un EBAIS de la CCSS."
Usage: #example
* insert VersionedExampleProfile(cr-bundle-laboratory-result)

* type = #document
// Identificador UUID propio de esta versión del Bundle, conforme a CRBundleDocumento.
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:00000000-0000-4000-8000-000000000002"
* meta.security[0] = http://terminology.hl7.org/CodeSystem/v3-Confidentiality#N
* timestamp = "2026-04-08T08:30:00-06:00"

* entry[composicion].fullUrl = "https://hl7.or.cr/fhir/labresult/Composition/CompositionHbA1cTamizajeEBAISExample"
* entry[composicion].resource = CompositionHbA1cTamizajeEBAISExample

* entry[diagnosticReport].fullUrl = "https://hl7.or.cr/fhir/labresult/DiagnosticReport/DiagnosticReportHbA1cTamizajeEBAISExample"
* entry[diagnosticReport].resource = DiagnosticReportHbA1cTamizajeEBAISExample

* entry[observation].fullUrl = "https://hl7.or.cr/fhir/labresult/Observation/ObservationHbA1cTamizajeEBAISExample"
* entry[observation].resource = ObservationHbA1cTamizajeEBAISExample

* entry[specimen].fullUrl = "https://hl7.or.cr/fhir/labresult/Specimen/SpecimenHbA1cTamizajeEBAISExample"
* entry[specimen].resource = SpecimenHbA1cTamizajeEBAISExample

* entry[patient].fullUrl = "https://hl7.or.cr/fhir/labresult/Patient/PatientHbA1cTamizajeEBAISExample"
* entry[patient].resource = PatientHbA1cTamizajeEBAISExample

* entry[organization][0].fullUrl = "https://hl7.or.cr/fhir/labresult/Organization/OrganizationEBAISGoicoechea2LabExample"
* entry[organization][0].resource = OrganizationEBAISGoicoechea2LabExample

* entry[organization][1].fullUrl = "https://hl7.or.cr/fhir/labresult/Organization/OrganizationEBAISGoicoechea2Example"
* entry[organization][1].resource = OrganizationEBAISGoicoechea2Example

* entry[organization][2].fullUrl = "https://hl7.or.cr/fhir/labresult/Organization/OrganizationCCSSExample"
* entry[organization][2].resource = OrganizationCCSSExample

* entry[practitioner].fullUrl = "https://hl7.or.cr/fhir/labresult/Practitioner/PractitionerLaboratoryResultExample"
* entry[practitioner].resource = PractitionerLaboratoryResultExample

* entry[practitionerRole].fullUrl = "https://hl7.or.cr/fhir/labresult/PractitionerRole/PractitionerRoleEBAISGoicoechea2LabExample"
* entry[practitionerRole].resource = PractitionerRoleEBAISGoicoechea2LabExample

Instance: BundleHbA1cSeguimientoEBAISExample
InstanceOf: CRBundleLaboratoryResult
Title: "Bundle Laboratorio - Seguimiento EBAIS (HbA1c)"
Description: "Ejemplo de Bundle document para intercambio de resultado HbA1c en seguimiento ambulatorio desde un EBAIS de la CCSS."
Usage: #example
* insert VersionedExampleProfile(cr-bundle-laboratory-result)

* type = #document
// Identificador UUID propio de esta versión del Bundle, conforme a CRBundleDocumento.
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:00000000-0000-4000-8000-000000000003"
* meta.security[0] = http://terminology.hl7.org/CodeSystem/v3-Confidentiality#N
* timestamp = "2026-04-08T09:45:00-06:00"

* entry[composicion].fullUrl = "https://hl7.or.cr/fhir/labresult/Composition/CompositionHbA1cSeguimientoEBAISExample"
* entry[composicion].resource = CompositionHbA1cSeguimientoEBAISExample

* entry[diagnosticReport].fullUrl = "https://hl7.or.cr/fhir/labresult/DiagnosticReport/DiagnosticReportHbA1cSeguimientoEBAISExample"
* entry[diagnosticReport].resource = DiagnosticReportHbA1cSeguimientoEBAISExample

* entry[observation].fullUrl = "https://hl7.or.cr/fhir/labresult/Observation/ObservationHbA1cSeguimientoEBAISExample"
* entry[observation].resource = ObservationHbA1cSeguimientoEBAISExample

* entry[specimen].fullUrl = "https://hl7.or.cr/fhir/labresult/Specimen/SpecimenHbA1cSeguimientoEBAISExample"
* entry[specimen].resource = SpecimenHbA1cSeguimientoEBAISExample

* entry[patient].fullUrl = "https://hl7.or.cr/fhir/labresult/Patient/PatientHbA1cSeguimientoEBAISExample"
* entry[patient].resource = PatientHbA1cSeguimientoEBAISExample

* entry[organization][0].fullUrl = "https://hl7.or.cr/fhir/labresult/Organization/OrganizationEBAISGoicoechea2LabExample"
* entry[organization][0].resource = OrganizationEBAISGoicoechea2LabExample

* entry[organization][1].fullUrl = "https://hl7.or.cr/fhir/labresult/Organization/OrganizationEBAISGoicoechea2Example"
* entry[organization][1].resource = OrganizationEBAISGoicoechea2Example

* entry[organization][2].fullUrl = "https://hl7.or.cr/fhir/labresult/Organization/OrganizationCCSSExample"
* entry[organization][2].resource = OrganizationCCSSExample

* entry[practitioner].fullUrl = "https://hl7.or.cr/fhir/labresult/Practitioner/PractitionerLaboratoryResultExample"
* entry[practitioner].resource = PractitionerLaboratoryResultExample

* entry[practitionerRole].fullUrl = "https://hl7.or.cr/fhir/labresult/PractitionerRole/PractitionerRoleEBAISGoicoechea2LabExample"
* entry[practitionerRole].resource = PractitionerRoleEBAISGoicoechea2LabExample

Instance: BundleHbA1cHospitalControlExample
InstanceOf: CRBundleLaboratoryResult
Title: "Bundle Laboratorio - Control Hospitalario (HbA1c)"
Description: "Ejemplo de Bundle document para intercambio de resultado HbA1c emitido desde laboratorio hospitalario de la CCSS."
Usage: #example
* insert VersionedExampleProfile(cr-bundle-laboratory-result)

* type = #document
// Identificador UUID propio de esta versión del Bundle, conforme a CRBundleDocumento.
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:00000000-0000-4000-8000-000000000004"
* meta.security[0] = http://terminology.hl7.org/CodeSystem/v3-Confidentiality#N
* timestamp = "2026-04-08T10:40:00-06:00"

* entry[composicion].fullUrl = "https://hl7.or.cr/fhir/labresult/Composition/CompositionHbA1cHospitalControlExample"
* entry[composicion].resource = CompositionHbA1cHospitalControlExample

* entry[diagnosticReport].fullUrl = "https://hl7.or.cr/fhir/labresult/DiagnosticReport/DiagnosticReportHbA1cHospitalControlExample"
* entry[diagnosticReport].resource = DiagnosticReportHbA1cHospitalControlExample

* entry[observation].fullUrl = "https://hl7.or.cr/fhir/labresult/Observation/ObservationHbA1cHospitalControlExample"
* entry[observation].resource = ObservationHbA1cHospitalControlExample

* entry[specimen].fullUrl = "https://hl7.or.cr/fhir/labresult/Specimen/SpecimenHbA1cHospitalControlExample"
* entry[specimen].resource = SpecimenHbA1cHospitalControlExample

* entry[patient].fullUrl = "https://hl7.or.cr/fhir/labresult/Patient/PatientHbA1cHospitalControlExample"
* entry[patient].resource = PatientHbA1cHospitalControlExample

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
