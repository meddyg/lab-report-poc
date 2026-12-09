<div class="cr-aviso-desarrollo" markdown="1">
**Guía en desarrollo: no se debe usar en producción.** Es un borrador propuesto como guía nacional de resultados de laboratorio para el sector privado, en discusión en las mesas de trabajo de la Iniciativa HL7® Costa Rica, y cambia sin aviso. Está en la etapa de diseño FHIR, publicación continua y discusión, con nivel de madurez FMM 0. Ver el [ciclo de vida de las guías](https://hl7.or.cr/fhir/core/ciclo-de-vida.html).

**Solo para el sector privado.** Por ahora, esta guía aplica únicamente al sector privado. Así se mantendrá hasta que el Ministerio de Salud publique la hoja de ruta de las guías de implementación públicas.
</div>

### Introducción

Esta guía de implementación define el **resultado de laboratorio clínico** de Costa Rica como documento clínico FHIR R5: el documento, el informe, las observaciones, la muestra, la firma digital y su trazabilidad. Se propone como borrador de la guía nacional para el intercambio de resultados de laboratorio del **sector privado**.

Parte de la [guía core de Costa Rica](https://hl7.or.cr/fhir/core), que define el documento clínico, el paciente, los profesionales, las organizaciones y su firma digital, y de la [guía de terminología de Costa Rica](https://hl7.or.cr/fhir/terminology).

### Alcance

La guía representa el resultado de laboratorio clínico. No aborda otros momentos del ciclo del resultado, como la orden de las pruebas, la toma de la muestra o la interpretación clínica.

Por ahora cubre los resultados de hemoglobina glicosilada (HbA1c) y de glucosa en ayunas. Se ampliará a otros resultados de laboratorio relevantes para la atención de salud en Costa Rica.

Los resultados de laboratorio epidemiológicos que se notifican al Ministerio de Salud tienen su propia guía en FHIR R4 ([Guía de notificaciones](https://www.ministeriodesalud.go.cr/fhir/)). La relación entre ambas se definirá con sus responsables, como describe la [guía core](https://hl7.or.cr/fhir/core).

### Seguridad y etiquetas de confidencialidad

Los resultados de laboratorio rutinarios representados en esta guía, como la hemoglobina glicosilada, no requieren etiquetas de seguridad adicionales en `meta.security`. El consentimiento previo del paciente, registrado con el recurso `Consent`, basta para gestionar la autorización de acceso a este tipo de resultados.

Las versiones futuras que incluyan resultados clínicamente sensibles (por ejemplo, VIH, toxicología o genética) usarán `meta.security` con códigos del sistema `http://terminology.hl7.org/CodeSystem/v3-Confidentiality`, además del registro de consentimiento.

### Antecedentes

La guía nace de la prueba de concepto de intercambio de resultados de laboratorio de Meddyg, Siftia y ESICOM. A partir de esta versión se presenta como borrador nacional bajo la Iniciativa HL7® Costa Rica, para discutirse en sus mesas de trabajo.

Se realizó una mini connectathón en la sede central de la ULACIT, con la participación de varias instituciones públicas y privadas.

### Instituciones participantes

Hasta ahora han participado en esta guía las siguientes instituciones. Se discutirá con las instituciones de la guía core en las mesas de trabajo.

<ul class="cr-logos">
  <li><a href="https://www.meddyg.com/" target="_blank" rel="noopener" no-external="true" title="Meddyg: sitio web"><img src="logos/meddyg.png" alt="Meddyg"/></a></li>
  <li><a href="https://siftia.tech/es/" target="_blank" rel="noopener" no-external="true" title="Siftia: sitio web"><img src="logos/siftia.png" alt="Siftia"/></a></li>
  <li><span class="cr-logo-texto">ESICOM</span></li>
  <li><a href="https://www.linkedin.com/company/global-life-centered-hub" target="_blank" rel="noopener" no-external="true" title="Global Life-Centered Hub: sitio web"><img src="logos/global-life-centered-hub.png" alt="Global Life-Centered Hub"/></a></li>
  <li><a href="https://www.ulacit.ac.cr/" target="_blank" rel="noopener" no-external="true" title="Universidad Latinoamericana de Ciencia y Tecnología (ULACIT): sitio web"><img src="logos/ulacit.png" alt="Universidad Latinoamericana de Ciencia y Tecnología (ULACIT)"/></a></li>
</ul>

### Autores

| Autor | Rol |
|-------|-----|
| Alejandro Benavides | Coordinación, autor y asesor - Meddyg |
| Juan Sánchez | Desarrollador FHIR - Meddyg |
| Paul Fervoy | Revisor - Siftia |
| Carlos Pravia | CTO - Siftia |

### Contacto

Iniciativa HL7® Costa Rica: [info@hl7.or.cr](mailto:info@hl7.or.cr), [hl7.or.cr](https://hl7.or.cr).
