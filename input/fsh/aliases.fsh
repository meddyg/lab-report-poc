// ==============================================================================================================
// Aliases para Sistemas de Codificación y Terminología
// ==============================================================================================================

// Sistemas de codificación internacionales
Alias: $loinc = http://loinc.org
Alias: $snomed = http://snomed.info/sct
Alias: $icd10 = http://hl7.org/fhir/sid/icd-10

// Alias para SNOMED CT (abreviado)
Alias: $sct = http://snomed.info/sct

// Alias para categorías de observación
Alias: $observation-category = http://terminology.hl7.org/CodeSystem/observation-category

// Alias para categorías v2-0074
Alias: $v2-0074 = http://terminology.hl7.org/CodeSystem/v2-0074

// Terminología FHIR core
Alias: $v2-0203 = http://terminology.hl7.org/CodeSystem/v2-0203
Alias: $device-category = http://hl7.org/fhir/device-category

// Fija los ejemplos contra la versión publicada del perfil que declaran.
RuleSet: VersionedExampleProfile(profileId)
* meta.profile[0] = "https://hl7.or.cr/fhir/labresult/StructureDefinition/{profileId}|0.1.0"

RuleSet: IdentificadorObservacion(establecimiento, codigo)
* identifier.use = #official
* identifier.system = "https://hl7.or.cr/fhir/sid/observacion/{establecimiento}"
* identifier.value = "{codigo}"

RuleSet: IdentificadorOrganizacionPoC(numero)
* identifier[0].use = #official
* identifier[0].type = https://hl7.or.cr/fhir/terminology/CodeSystem/cr-tipo-identificacion-organizacion#cedula-juridica "Cédula Jurídica"
* identifier[0].system = "https://hl7.or.cr/fhir/sid/cedula-juridica"
* identifier[0].value = "{numero}"
