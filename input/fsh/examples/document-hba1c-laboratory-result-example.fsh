// ==============================================================================================================
// Instances: Ejemplo de Documento Clínico HbA1c
// Patrón: Composition + DiagnosticReport dentro de Bundle tipo document
// ==============================================================================================================

Instance: SpecimenHbA1cLaboratoryResultExample
InstanceOf: CRSpecimenLaboratoryResult
Title: "Muestra de Laboratorio - HbA1c"
Description: "Ejemplo de Specimen para resultado de laboratorio de HbA1c."
Usage: #example
* insert VersionedExampleProfile(cr-specimen-laboratory-result)

* language = #es
* text.status = #generated
* text.div = "<div xmlns='http://www.w3.org/1999/xhtml' lang='es' xml:lang='es'><p>Muestra de sangre venosa para análisis de HbA1c.</p></div>"
* status = #available
* type = $snomed#122555007
* subject = Reference(PatientLaboratoryResultExample)
* collection.collectedDateTime = "2026-04-07T08:15:00-06:00"
* receivedTime = "2026-04-07T08:45:00-06:00"

Instance: PractitionerRoleHospitalMexicoLabExample
InstanceOf: CRPractitionerRoleLaboratoryResult
Title: "Rol Profesional Laboratorio Hospital México"
Description: "Ejemplo de contexto organizacional del profesional que reporta resultados de laboratorio."
Usage: #example
* insert VersionedExampleProfile(cr-practitioner-role-laboratory-result)

* language = #es
* text.status = #generated
* text.div = "<div xmlns='http://www.w3.org/1999/xhtml' lang='es' xml:lang='es'><p>Rol profesional del laboratorio del Hospital México para reporte de HbA1c.</p></div>"
* active = true
* practitioner = Reference(PractitionerLaboratoryResultExample)
* organization = Reference(OrganizationHospitalMexicoLabExample)
* code[profesion] = https://hl7.or.cr/fhir/terminology/CodeSystem/cr-profesion-salud#medicina "Medicina"

Instance: ObservationHbA1cLaboratoryResultExample
InstanceOf: CRObservationLaboratoryResult
Title: "Observación de Laboratorio - HbA1c"
Description: "Ejemplo de Observation para resultado de laboratorio de HbA1c en porcentaje."
Usage: #example
* insert VersionedExampleProfile(cr-observation-laboratory-result)
* insert IdentificadorObservacion(cj-3101000100, OBS-HBA1C-004)
* meta.security[confidencialidad] = http://terminology.hl7.org/CodeSystem/v3-Confidentiality#N

* language = #es
* text.status = #generated
* text.div = "<div xmlns='http://www.w3.org/1999/xhtml' lang='es' xml:lang='es'><p>Resultado de HbA1c en sangre venosa: 7.1%.</p></div>"
* status = #final
* category = http://terminology.hl7.org/CodeSystem/observation-category#laboratory
* code = $loinc#4548-4
* subject = Reference(PatientLaboratoryResultExample)
* effectiveDateTime = "2026-04-07T09:00:00-06:00"
* issued = "2026-04-07T09:30:00-06:00"
* performer[0] = Reference(OrganizationHospitalMexicoLabExample)
* performer[1] = Reference(PractitionerRoleHospitalMexicoLabExample)
* valueQuantity.value = 7.1
* valueQuantity.system = "http://unitsofmeasure.org"
* valueQuantity.code = #%
* valueQuantity.unit = "%"
* interpretation = http://terminology.hl7.org/CodeSystem/v3-ObservationInterpretation#H
* method = $snomed#726449005
* specimen = Reference(SpecimenHbA1cLaboratoryResultExample)
* referenceRange.text = "Rango de referencia para adulto: 4.0% - 5.6%"

Instance: DiagnosticReportHbA1cLaboratoryResultExample
InstanceOf: CRDiagnosticReportLaboratoryResult
Title: "Reporte Diagnóstico de Laboratorio - HbA1c"
Description: "Ejemplo de DiagnosticReport para resultado de laboratorio de HbA1c."
Usage: #example
* insert VersionedExampleProfile(cr-diagnostic-report-laboratory-result)

* language = #es
* text.status = #generated
* text.div = "<div xmlns='http://www.w3.org/1999/xhtml' lang='es' xml:lang='es'><p>Reporte de laboratorio de HbA1c con resultado superior al rango esperado.</p></div>"
* status = #final
* code = $loinc#4548-4
* subject = Reference(PatientLaboratoryResultExample)
* effectiveDateTime = "2026-04-07T09:00:00-06:00"
* issued = "2026-04-07T09:30:00-06:00"
* performer[0] = Reference(OrganizationHospitalMexicoLabExample)
* performer[1] = Reference(PractitionerRoleHospitalMexicoLabExample)
* specimen[0] = Reference(SpecimenHbA1cLaboratoryResultExample)
* result[0].reference = "https://hl7.or.cr/fhir/labresult/Observation/ObservationHbA1cLaboratoryResultExample"
* conclusion = "Resultado de HbA1c por encima del rango esperado para control glucémico normal."

Instance: CompositionHbA1cLaboratoryResultExample
InstanceOf: CRCompositionLaboratoryResult
Title: "Documento Clínico de Laboratorio - HbA1c"
Description: "Ejemplo de Composition para documento clínico de resultado de laboratorio de HbA1c."
Usage: #example
* insert VersionedExampleProfile(cr-composition-laboratory-result)

* language = #es
* text.status = #generated
* text.div = "<div xmlns='http://www.w3.org/1999/xhtml' lang='es' xml:lang='es'><p>Documento clínico de resultados de laboratorio para prueba HbA1c.</p></div>"
* identifier.system = "https://hl7.or.cr/fhir/sid/documento/cj-3101000100"
* identifier.value = "DOC-HBA1C"
* version = "1"
* meta.security[confidencialidad] = http://terminology.hl7.org/CodeSystem/v3-Confidentiality#N
// La atestacion vive aqui y no en Signature.who: el sobre del Bundle no
// esta cubierto por la firma. Ver la pagina Alcance de la firma digital.
* attester[0].mode = http://hl7.org/fhir/composition-attestation-mode#legal
* attester[0].time = "2026-04-07T09:35:00-06:00"
* attester[0].party = Reference(PractitionerRoleHospitalMexicoLabExample)
* status = #final
* type = $loinc#11502-2
* subject = Reference(PatientLaboratoryResultExample)
* date = "2026-04-07T09:35:00-06:00"
* author[0] = Reference(OrganizationHospitalMexicoLabExample)
* author[1] = Reference(PractitionerRoleHospitalMexicoLabExample)
* custodian = Reference(OrganizationHospitalMexicoExample)
* title = "Reporte de laboratorio HbA1c"
* section[0].title = "Resultados de laboratorio"
* section[0].text.status = #generated
* section[0].text.div = "<div xmlns='http://www.w3.org/1999/xhtml' lang='es'><p>Resultado de HbA1c del paciente.</p></div>"
* section[0].entry[0].reference = "https://hl7.or.cr/fhir/labresult/DiagnosticReport/DiagnosticReportHbA1cLaboratoryResultExample"

Instance: BundleHbA1cLaboratoryResultDocumentExample
InstanceOf: CRBundleLaboratoryResult
Title: "Bundle Documento de Laboratorio - HbA1c"
Description: "Ejemplo de Bundle tipo document centrado en Composition y DiagnosticReport para intercambio de resultado de laboratorio de HbA1c."
Usage: #example
* insert VersionedExampleProfile(cr-bundle-laboratory-result)

* type = #document
// Identificador UUID propio de esta versión del Bundle, conforme a CRBundleDocumento.
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:00000000-0000-4000-8000-000000000005"
* meta.security[0] = http://terminology.hl7.org/CodeSystem/v3-Confidentiality#N
* timestamp = "2026-04-07T09:35:00-06:00"
* entry[composicion].fullUrl = "https://hl7.or.cr/fhir/labresult/Composition/CompositionHbA1cLaboratoryResultExample"
* entry[composicion].resource = CompositionHbA1cLaboratoryResultExample

* entry[diagnosticReport].fullUrl = "https://hl7.or.cr/fhir/labresult/DiagnosticReport/DiagnosticReportHbA1cLaboratoryResultExample"
* entry[diagnosticReport].resource = DiagnosticReportHbA1cLaboratoryResultExample

* entry[observation].fullUrl = "https://hl7.or.cr/fhir/labresult/Observation/ObservationHbA1cLaboratoryResultExample"
* entry[observation].resource = ObservationHbA1cLaboratoryResultExample

* entry[specimen].fullUrl = "https://hl7.or.cr/fhir/labresult/Specimen/SpecimenHbA1cLaboratoryResultExample"
* entry[specimen].resource = SpecimenHbA1cLaboratoryResultExample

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
