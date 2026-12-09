// ==============================================================================================================
// NamingSystem: Identificador de Reporte Proveedor
// ==============================================================================================================

Instance: ReporteProveedorIdentifierNamingSystem
InstanceOf: NamingSystem
Usage: #definition

* name = "ReporteProveedorIdentifierNamingSystem"
* version = "0.1.0"
* status = #draft
* kind = #identifier
* date = "2026-05-22"
* publisher = "Iniciativa HL7 Costa Rica"
* description = "URI de sistema para el identificador de reporte asignado por el proveedor de laboratorio."

* uniqueId[0].type = #uri
* uniqueId[0].value = "https://hl7.or.cr/fhir/labresult/sid/reporte-proveedor"
* uniqueId[0].preferred = true
