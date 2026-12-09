// ==============================================================================================================
// Instances: Ejemplos de Composition HbA1c por escenario
// ==============================================================================================================

Instance: CompositionHbA1cTamizajeEBAISExample
InstanceOf: CRCompositionLaboratoryResult
Title: "Composition Laboratorio - Tamizaje EBAIS (HbA1c)"
Description: "Ejemplo de Composition para documento clínico de tamizaje HbA1c emitido desde un EBAIS de la CCSS."
Usage: #example
* insert VersionedExampleProfile(cr-composition-laboratory-result)

* language = #es
* text.status = #generated
* text.div = "<div xmlns='http://www.w3.org/1999/xhtml' lang='es' xml:lang='es'><p>Documento clínico de tamizaje HbA1c emitido por EBAIS.</p></div>"
* identifier.system = "https://hl7.or.cr/fhir/sid/documento/cj-3101000200"
* identifier.value = "DOC-HBA1CTAMIZAJEEBAIS"
* version = "1"
* meta.security[confidencialidad] = http://terminology.hl7.org/CodeSystem/v3-Confidentiality#N
// La atestacion vive aqui y no en Signature.who: el sobre del Bundle no
// esta cubierto por la firma. Ver la pagina Alcance de la firma digital.
* attester[0].mode = http://hl7.org/fhir/composition-attestation-mode#legal
* attester[0].time = "2026-04-08T08:30:00-06:00"
* attester[0].party = Reference(PractitionerRoleEBAISGoicoechea2LabExample)
* status = #final
* type = $loinc#11502-2
* subject = Reference(PatientHbA1cTamizajeEBAISExample)
* date = "2026-04-08T08:30:00-06:00"
* author[0] = Reference(OrganizationEBAISGoicoechea2LabExample)
* author[1] = Reference(PractitionerRoleEBAISGoicoechea2LabExample)
* custodian = Reference(OrganizationEBAISGoicoechea2Example)
* title = "Reporte de laboratorio HbA1c - Tamizaje en EBAIS"
* section[0].title = "Resultados de tamizaje metabólico"
* section[0].text.status = #generated
* section[0].text.div = "<div xmlns='http://www.w3.org/1999/xhtml' lang='es'><p>Resultado HbA1c de tamizaje metabólico.</p></div>"
* section[0].entry[0].reference = "https://hl7.or.cr/fhir/labresult/DiagnosticReport/DiagnosticReportHbA1cTamizajeEBAISExample"

Instance: CompositionHbA1cSeguimientoEBAISExample
InstanceOf: CRCompositionLaboratoryResult
Title: "Composition Laboratorio - Seguimiento EBAIS (HbA1c)"
Description: "Ejemplo de Composition para documento clínico de seguimiento HbA1c en primer nivel de atención."
Usage: #example
* insert VersionedExampleProfile(cr-composition-laboratory-result)

* language = #es
* text.status = #generated
* text.div = "<div xmlns='http://www.w3.org/1999/xhtml' lang='es' xml:lang='es'><p>Documento clínico de seguimiento HbA1c en primer nivel de atención.</p></div>"
* identifier.system = "https://hl7.or.cr/fhir/sid/documento/cj-3101000200"
* identifier.value = "DOC-HBA1CSEGUIMIENTOEBAIS"
* version = "1"
* meta.security[confidencialidad] = http://terminology.hl7.org/CodeSystem/v3-Confidentiality#N
// La atestacion vive aqui y no en Signature.who: el sobre del Bundle no
// esta cubierto por la firma. Ver la pagina Alcance de la firma digital.
* attester[0].mode = http://hl7.org/fhir/composition-attestation-mode#legal
* attester[0].time = "2026-04-08T09:45:00-06:00"
* attester[0].party = Reference(PractitionerRoleEBAISGoicoechea2LabExample)
* status = #final
* type = $loinc#11502-2
* subject = Reference(PatientHbA1cSeguimientoEBAISExample)
* date = "2026-04-08T09:45:00-06:00"
* author[0] = Reference(OrganizationEBAISGoicoechea2LabExample)
* author[1] = Reference(PractitionerRoleEBAISGoicoechea2LabExample)
* custodian = Reference(OrganizationEBAISGoicoechea2Example)
* title = "Reporte de laboratorio HbA1c - Seguimiento en EBAIS"
* section[0].title = "Resultados de seguimiento crónico"
* section[0].text.status = #generated
* section[0].text.div = "<div xmlns='http://www.w3.org/1999/xhtml' lang='es'><p>Resultado HbA1c de seguimiento crónico.</p></div>"
* section[0].entry[0].reference = "https://hl7.or.cr/fhir/labresult/DiagnosticReport/DiagnosticReportHbA1cSeguimientoEBAISExample"

Instance: CompositionHbA1cHospitalControlExample
InstanceOf: CRCompositionLaboratoryResult
Title: "Composition Laboratorio - Control Hospitalario (HbA1c)"
Description: "Ejemplo de Composition para documento clínico de resultado HbA1c emitido desde laboratorio hospitalario."
Usage: #example
* insert VersionedExampleProfile(cr-composition-laboratory-result)

* language = #es
* text.status = #generated
* text.div = "<div xmlns='http://www.w3.org/1999/xhtml' lang='es' xml:lang='es'><p>Documento clínico de resultado HbA1c emitido por laboratorio hospitalario.</p></div>"
* identifier.system = "https://hl7.or.cr/fhir/sid/documento/cj-3101000100"
* identifier.value = "DOC-HBA1CHOSPITALCONTROL"
* version = "1"
* meta.security[confidencialidad] = http://terminology.hl7.org/CodeSystem/v3-Confidentiality#N
// La atestacion vive aqui y no en Signature.who: el sobre del Bundle no
// esta cubierto por la firma. Ver la pagina Alcance de la firma digital.
* attester[0].mode = http://hl7.org/fhir/composition-attestation-mode#legal
* attester[0].time = "2026-04-08T10:40:00-06:00"
* attester[0].party = Reference(PractitionerRoleHospitalMexicoLabExample)
* status = #final
* type = $loinc#11502-2
* subject = Reference(PatientHbA1cHospitalControlExample)
* date = "2026-04-08T10:40:00-06:00"
* author[0] = Reference(OrganizationHospitalMexicoLabExample)
* author[1] = Reference(PractitionerRoleHospitalMexicoLabExample)
* custodian = Reference(OrganizationHospitalMexicoExample)
* title = "Reporte de laboratorio HbA1c - Control hospitalario"
* section[0].title = "Resultados de laboratorio hospitalario"
* section[0].text.status = #generated
* section[0].text.div = "<div xmlns='http://www.w3.org/1999/xhtml' lang='es'><p>Resultado HbA1c del laboratorio hospitalario.</p></div>"
* section[0].entry[0].reference = "https://hl7.or.cr/fhir/labresult/DiagnosticReport/DiagnosticReportHbA1cHospitalControlExample"
