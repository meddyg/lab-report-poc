// ==============================================================================================================
// Instances: Ejemplos de AuditEvent para Resultados de Laboratorio HbA1c
// Basado en: CRAuditEventLaboratoryResult
//
// Escenarios cubiertos:
//   1. FHIR Repository registra un DiagnosticReport (create)
//   2. FHIR Repository registra consulta de resultado por Client FHIR (read)
//   3. Document Registry registra el índice del documento (create)
//   4. Patient Identity Source registra resolución de identidad (query)
//   5. Consent registra consulta del consentimiento previo (read)
// Las direcciones 192.0.2.x son TEST-NET-1, reservadas para documentación por RFC 5737; no son endpoints reales.
// ==============================================================================================================

// --- 1. FHIR Repository: registro del DiagnosticReport (create) ---
Instance: AuditEventRepositoryCreateDiagnosticReportExample
InstanceOf: CRAuditEventLaboratoryResult
Title: "AuditEvent - FHIR Repository: Registro DiagnosticReport"
Description: "AuditEvent generado por el FHIR Repository al recibir y persistir el DiagnosticReport HbA1c proveniente del laboratorio. Las direcciones 192.0.2.x son TEST-NET-1 reservadas para documentación, no endpoints reales."
Usage: #example
* insert VersionedExampleProfile(cr-auditevent-laboratory-result)

* language = #es
* text.status = #generated
* text.div = "<div xmlns='http://www.w3.org/1999/xhtml' lang='es' xml:lang='es'><p>AuditEvent: FHIR Repository registró DiagnosticReport HbA1c (create).</p></div>"

* category = http://terminology.hl7.org/CodeSystem/audit-event-type#rest
* code = http://hl7.org/fhir/restful-interaction#create "create"
* action = #C
* severity = #informational
* recorded = "2026-04-08T08:25:10-06:00"
* outcome.code = http://hl7.org/fhir/issue-severity#success

* agent[solicitante].requestor = true
* agent[solicitante].type = http://dicom.nema.org/resources/ontology/DCM#110153 "Source Role ID"
* agent[solicitante].who = Reference(DeviceEBAISLabSystemExample)
* agent[solicitante].networkString = "192.0.2.10"

* agent[receptor].requestor = false
* agent[receptor].type = http://dicom.nema.org/resources/ontology/DCM#110152 "Destination Role ID"
* agent[receptor].who = Reference(DeviceMeddygRepositoryExample)
* agent[receptor].networkString = "192.0.2.20"

* source.observer = Reference(DeviceMeddygRepositoryExample)
* source.type = http://terminology.hl7.org/CodeSystem/security-source-type#4

* entity[0].what = Reference(DiagnosticReportHbA1cTamizajeEBAISExample)
* entity[0].role = http://terminology.hl7.org/CodeSystem/object-role#4

// --- 2. FHIR Repository: consulta de resultado por Client FHIR (read) ---
Instance: AuditEventRepositoryReadDiagnosticReportExample
InstanceOf: CRAuditEventLaboratoryResult
Title: "AuditEvent - FHIR Repository: Consulta DiagnosticReport por Client FHIR"
Description: "AuditEvent generado por el FHIR Repository cuando un Client FHIR consulta el resultado HbA1c de un paciente. Las direcciones 192.0.2.x son TEST-NET-1 reservadas para documentación, no endpoints reales."
Usage: #example
* insert VersionedExampleProfile(cr-auditevent-laboratory-result)

* language = #es
* text.status = #generated
* text.div = "<div xmlns='http://www.w3.org/1999/xhtml' lang='es' xml:lang='es'><p>AuditEvent: FHIR Repository procesó consulta de DiagnosticReport HbA1c por Client FHIR (read).</p></div>"

* category = http://terminology.hl7.org/CodeSystem/audit-event-type#rest
* code = http://hl7.org/fhir/restful-interaction#read "read"
* action = #R
* severity = #informational
* recorded = "2026-04-08T10:05:00-06:00"
* outcome.code = http://hl7.org/fhir/issue-severity#success

* agent[solicitante].requestor = true
* agent[solicitante].type = http://dicom.nema.org/resources/ontology/DCM#110152 "Destination Role ID"
* agent[solicitante].who = Reference(DeviceMeddygClientExample)
* agent[solicitante].networkString = "192.0.2.30"

* agent[receptor].requestor = false
* agent[receptor].type = http://dicom.nema.org/resources/ontology/DCM#110153 "Source Role ID"
* agent[receptor].who = Reference(DeviceMeddygRepositoryExample)
* agent[receptor].networkString = "192.0.2.20"

* source.observer = Reference(DeviceMeddygRepositoryExample)
* source.type = http://terminology.hl7.org/CodeSystem/security-source-type#4

* entity[0].what = Reference(DiagnosticReportHbA1cTamizajeEBAISExample)
* entity[0].role = http://terminology.hl7.org/CodeSystem/object-role#4

// --- 3. Document Registry: registro del documento en índice (create) ---
Instance: AuditEventDocumentRegistryCreateExample
InstanceOf: CRAuditEventLaboratoryResult
Title: "AuditEvent - Document Registry: Registro en índice"
Description: "AuditEvent generado por el Document Registry al indexar el documento de resultado HbA1c recibido del laboratorio. Las direcciones 192.0.2.x son TEST-NET-1 reservadas para documentación, no endpoints reales."
Usage: #example
* insert VersionedExampleProfile(cr-auditevent-laboratory-result)

* language = #es
* text.status = #generated
* text.div = "<div xmlns='http://www.w3.org/1999/xhtml' lang='es' xml:lang='es'><p>AuditEvent: Document Registry indexó documento de resultado HbA1c (create).</p></div>"

* category = http://terminology.hl7.org/CodeSystem/audit-event-type#rest
* code = http://hl7.org/fhir/restful-interaction#create "create"
* action = #C
* severity = #informational
* recorded = "2026-04-08T08:25:05-06:00"
* outcome.code = http://hl7.org/fhir/issue-severity#success

* agent[solicitante].requestor = true
* agent[solicitante].type = http://dicom.nema.org/resources/ontology/DCM#110153 "Source Role ID"
* agent[solicitante].who = Reference(DeviceEBAISLabSystemExample)
* agent[solicitante].networkString = "192.0.2.10"

* agent[receptor].requestor = false
* agent[receptor].type = http://dicom.nema.org/resources/ontology/DCM#110152 "Destination Role ID"
* agent[receptor].who = Reference(DeviceDocumentRegistryExample)
* agent[receptor].networkString = "192.0.2.40"

* source.observer = Reference(DeviceDocumentRegistryExample)
* source.type = http://terminology.hl7.org/CodeSystem/security-source-type#4

* entity[0].what = Reference(DiagnosticReportHbA1cTamizajeEBAISExample)
* entity[0].role = http://terminology.hl7.org/CodeSystem/object-role#4

// --- 4. Patient Identity Source: resolución de identidad del paciente (query) ---
Instance: AuditEventPatientIdentityQueryExample
InstanceOf: CRAuditEventLaboratoryResult
Title: "AuditEvent - Patient Identity Source: Resolución de identidad"
Description: "AuditEvent generado por el Patient Identity Source al recibir una consulta de identidad del paciente desde el Client FHIR antes de acceder al resultado. Las direcciones 192.0.2.x son TEST-NET-1 reservadas para documentación, no endpoints reales."
Usage: #example
* insert VersionedExampleProfile(cr-auditevent-laboratory-result)

* language = #es
* text.status = #generated
* text.div = "<div xmlns='http://www.w3.org/1999/xhtml' lang='es' xml:lang='es'><p>AuditEvent: Patient Identity Source procesó consulta de identidad de paciente (query).</p></div>"

* category = http://terminology.hl7.org/CodeSystem/audit-event-type#rest
* code = http://hl7.org/fhir/restful-interaction#search-type "search-type"
* action = #R
* severity = #informational
* recorded = "2026-04-08T10:04:50-06:00"
* outcome.code = http://hl7.org/fhir/issue-severity#success
* patient = Reference(PatientHbA1cTamizajeEBAISExample)
* authorization = http://terminology.hl7.org/CodeSystem/v3-ActReason#TREAT
* authorization.text = "Atención"

* agent[solicitante].requestor = true
* agent[solicitante].type = http://dicom.nema.org/resources/ontology/DCM#110153 "Source Role ID"
* agent[solicitante].who = Reference(DeviceMeddygClientExample)
* agent[solicitante].networkString = "192.0.2.30"

* agent[receptor].requestor = false
* agent[receptor].type = http://dicom.nema.org/resources/ontology/DCM#110152 "Destination Role ID"
* agent[receptor].who = Reference(DevicePatientIdentitySourceExample)
* agent[receptor].networkString = "192.0.2.50"

* source.observer = Reference(DevicePatientIdentitySourceExample)
* source.type = http://terminology.hl7.org/CodeSystem/security-source-type#4

* entity[0].what = Reference(PatientHbA1cTamizajeEBAISExample)
* entity[0].role = http://terminology.hl7.org/CodeSystem/object-role#1

// --- 5. Consent: consulta del consentimiento previo del paciente (read) ---
Instance: AuditEventConsentReadExample
InstanceOf: CRAuditEventLaboratoryResult
Title: "AuditEvent - Consent: Consulta de consentimiento previo"
Description: "AuditEvent generado por el sistema de Consent al ser consultado para verificar que el paciente autorizó el acceso al resultado HbA1c. Las direcciones 192.0.2.x son TEST-NET-1 reservadas para documentación, no endpoints reales."
Usage: #example
* insert VersionedExampleProfile(cr-auditevent-laboratory-result)

* language = #es
* text.status = #generated
* text.div = "<div xmlns='http://www.w3.org/1999/xhtml' lang='es' xml:lang='es'><p>AuditEvent: Sistema de Consent procesó consulta de consentimiento previo del paciente (read).</p></div>"

* category = http://terminology.hl7.org/CodeSystem/audit-event-type#rest
* code = http://hl7.org/fhir/restful-interaction#read "read"
* action = #R
* severity = #informational
* recorded = "2026-04-08T10:04:55-06:00"
* outcome.code = http://hl7.org/fhir/issue-severity#success

* agent[solicitante].requestor = true
* agent[solicitante].type = http://dicom.nema.org/resources/ontology/DCM#110153 "Source Role ID"
* agent[solicitante].who = Reference(DeviceMeddygRepositoryExample)
* agent[solicitante].networkString = "192.0.2.20"

* agent[receptor].requestor = false
* agent[receptor].type = http://dicom.nema.org/resources/ontology/DCM#110152 "Destination Role ID"
* agent[receptor].who = Reference(DeviceConsentServiceExample)
* agent[receptor].networkString = "192.0.2.60"

* source.observer = Reference(DeviceConsentServiceExample)
* source.type = http://terminology.hl7.org/CodeSystem/security-source-type#4

* entity[0].what.display = "Consent HbA1c Tamizaje - Paciente autorizado"
* entity[0].role = http://terminology.hl7.org/CodeSystem/object-role#4

// ==============================================================================================================
// Organizaciones de soporte para ejemplos AuditEvent
// ==============================================================================================================

Instance: OrganizationMeddygClientExample
InstanceOf: CROrganizationLaboratoryResult
Title: "Meddyg - Client FHIR"
Description: "Organización Meddyg en su rol de Client FHIR que solicita resultados de laboratorio."
Usage: #example
* insert VersionedExampleProfile(cr-organization-laboratory-result)
* insert IdentificadorOrganizacionPoC(3101000101)

* language = #es
* text.status = #generated
* text.div = "<div xmlns='http://www.w3.org/1999/xhtml' lang='es' xml:lang='es'><p>Meddyg como Client FHIR solicitante de resultados.</p></div>"
* name = "Meddyg - Client FHIR"
* active = true

Instance: OrganizationDocumentRegistryExample
InstanceOf: CROrganizationLaboratoryResult
Title: "Document Registry - PoC Costa Rica"
Description: "Sistema de registro de documentos clínicos del ecosistema FHIR del PoC de Costa Rica."
Usage: #example
* insert VersionedExampleProfile(cr-organization-laboratory-result)
* insert IdentificadorOrganizacionPoC(3101000102)

* language = #es
* text.status = #generated
* text.div = "<div xmlns='http://www.w3.org/1999/xhtml' lang='es' xml:lang='es'><p>Document Registry del PoC de Costa Rica.</p></div>"
* name = "Document Registry - PoC Costa Rica"
* active = true

Instance: OrganizationPatientIdentitySourceExample
InstanceOf: CROrganizationLaboratoryResult
Title: "Patient Identity Source - PoC Costa Rica"
Description: "Sistema de identificación de pacientes del ecosistema FHIR del PoC de Costa Rica."
Usage: #example
* insert VersionedExampleProfile(cr-organization-laboratory-result)
* insert IdentificadorOrganizacionPoC(3101000103)

* language = #es
* text.status = #generated
* text.div = "<div xmlns='http://www.w3.org/1999/xhtml' lang='es' xml:lang='es'><p>Patient Identity Source del PoC de Costa Rica.</p></div>"
* name = "Patient Identity Source - PoC Costa Rica"
* active = true

Instance: OrganizationConsentServiceExample
InstanceOf: CROrganizationLaboratoryResult
Title: "Consent Service - PoC Costa Rica"
Description: "Sistema de gestión de consentimientos del ecosistema FHIR del PoC de Costa Rica."
Usage: #example
* insert VersionedExampleProfile(cr-organization-laboratory-result)
* insert IdentificadorOrganizacionPoC(3101000104)

* language = #es
* text.status = #generated
* text.div = "<div xmlns='http://www.w3.org/1999/xhtml' lang='es' xml:lang='es'><p>Servicio de Consent del PoC de Costa Rica.</p></div>"
* name = "Consent Service - PoC Costa Rica"
* active = true

// Sistemas representados como Device conforme a Core: AuditEvent.source.observer y agent.who
// solo admiten sistemas registrados en el HIE (CRDeviceSistema), no recursos Organization.
Instance: DeviceEBAISLabSystemExample
InstanceOf: CRDeviceSistema
Title: "LIS del laboratorio EBAIS de ejemplo"
Description: "Sistema de laboratorio que origina el resultado HbA1c."
Usage: #example
* identifier.system = "https://hl7.or.cr/fhir/sid/sistema/cj-3101000200"
* identifier.value = "lis-ebais"
* status = #active
* displayName = "LIS del laboratorio EBAIS de ejemplo"
* manufacturer = "CCSS"
* version.value = "1.0.0"
* version.installDate = "2026-01-01T00:00:00-06:00"
* category = $device-category#software
* type = https://hl7.or.cr/fhir/terminology/CodeSystem/cr-tipo-sistema-informacion#lis "Sistema de laboratorio"
* owner = Reference(OrganizationEBAISGoicoechea2LabExample)

Instance: DeviceMeddygRepositoryExample
InstanceOf: CRDeviceSistema
Title: "Repositorio FHIR Meddyg"
Description: "Sistema que persiste los resultados y registra los eventos de auditoría."
Usage: #example
* identifier.system = "https://hl7.or.cr/fhir/sid/sistema/cj-3101234567"
* identifier.value = "repositorio-fhir"
* status = #active
* displayName = "Repositorio FHIR Meddyg"
* manufacturer = "Meddyg"
* version.value = "1.0.0"
* version.installDate = "2026-01-01T00:00:00-06:00"
* category = $device-category#software
* type = https://hl7.or.cr/fhir/terminology/CodeSystem/cr-tipo-sistema-informacion#repositorio-documentos "Repositorio de documentos"
* owner = Reference(OrganizationMeddygRepositoryExample)

Instance: DeviceMeddygClientExample
InstanceOf: CRDeviceSistema
Title: "Cliente FHIR Meddyg"
Description: "Sistema cliente que solicita resultados al repositorio."
Usage: #example
* identifier.system = "https://hl7.or.cr/fhir/sid/sistema/cj-3101234567"
* identifier.value = "cliente-fhir"
* status = #active
* displayName = "Cliente FHIR Meddyg"
* manufacturer = "Meddyg"
* version.value = "1.0.0"
* version.installDate = "2026-01-01T00:00:00-06:00"
* category = $device-category#software
* type = https://hl7.or.cr/fhir/terminology/CodeSystem/cr-tipo-sistema-informacion#hce "Expediente electrónico"
* owner = Reference(OrganizationMeddygClientExample)

Instance: DeviceDocumentRegistryExample
InstanceOf: CRDeviceSistema
Title: "Registro de documentos del PoC"
Description: "Sistema de registro de documentos clínicos del PoC."
Usage: #example
* identifier.system = "https://hl7.or.cr/fhir/sid/sistema/cj-3101000100"
* identifier.value = "registro-documentos"
* status = #active
* displayName = "Registro de documentos del PoC"
* manufacturer = "Meddyg"
* version.value = "1.0.0"
* version.installDate = "2026-01-01T00:00:00-06:00"
* category = $device-category#software
* type = https://hl7.or.cr/fhir/terminology/CodeSystem/cr-tipo-sistema-informacion#repositorio-documentos "Repositorio de documentos"
* owner = Reference(OrganizationDocumentRegistryExample)

Instance: DevicePatientIdentitySourceExample
InstanceOf: CRDeviceSistema
Title: "Fuente de identidad de pacientes del PoC"
Description: "Sistema que resuelve la identidad de pacientes para el flujo de laboratorio."
Usage: #example
* identifier.system = "https://hl7.or.cr/fhir/sid/sistema/cj-3101000100"
* identifier.value = "mpi-poc"
* status = #active
* displayName = "Fuente de identidad de pacientes del PoC"
* manufacturer = "Meddyg"
* version.value = "1.0.0"
* version.installDate = "2026-01-01T00:00:00-06:00"
* category = $device-category#software
* type = https://hl7.or.cr/fhir/terminology/CodeSystem/cr-tipo-sistema-informacion#mpi "Índice maestro de pacientes"
* owner = Reference(OrganizationPatientIdentitySourceExample)

Instance: DeviceConsentServiceExample
InstanceOf: CRDeviceSistema
Title: "Servicio de consentimiento del PoC"
Description: "Sistema que verifica el consentimiento antes del acceso al resultado."
Usage: #example
* identifier.system = "https://hl7.or.cr/fhir/sid/sistema/cj-3101000100"
* identifier.value = "servicio-consentimiento"
* status = #active
* displayName = "Servicio de consentimiento del PoC"
* manufacturer = "Meddyg"
* version.value = "1.0.0"
* version.installDate = "2026-01-01T00:00:00-06:00"
* category = $device-category#software
* type = https://hl7.or.cr/fhir/terminology/CodeSystem/cr-tipo-sistema-informacion#repositorio-documentos "Repositorio de documentos"
* owner = Reference(OrganizationConsentServiceExample)
