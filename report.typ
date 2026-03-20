// ============================================================
//  INFORME DE RECONOCIMIENTO PASIVO — OSINT
//  Asignatura: Técnicas de Hacking
//  Objetivo:   bbva.com
// ============================================================

#set document(
  title: "Informe de Reconocimiento Pasivo — OSINT: bbva.com",
  author: "Tu Nombre Aquí",
)

#set page(
  paper: "a4",
  margin: (top: 2.5cm, bottom: 2.5cm, left: 3cm, right: 2.5cm),
  numbering: "1",
  number-align: center,
)

#set text(
  font: "New Computer Modern",
  size: 11pt,
  lang: "es",
)

#set heading(numbering: "1.")

#set par(
  justify: true,
  leading: 0.75em,
)

// ── PORTADA ──────────────────────────────────────────────────
#align(center)[
  #v(3cm)
  #text(size: 14pt, weight: "bold")[
    UNIVERSIDAD EUROPEA DE MADRID
  ]
  #v(0.5cm)
  #text(size: 12pt)[
    Laboratorio de Hacking — Reconocimiento Pasivo
  ]
  #v(3cm)
  #text(size: 18pt, weight: "bold")[
    Informe de Reconocimiento Pasivo (OSINT)
  ]
  #v(0.5cm)
  #text(size: 14pt)[
    Objetivo: #emph[bbva.com]
  ]
  #v(4cm)
  #grid(
    columns: (1fr, 1fr),
    align: (left, right),
    [
      *Autor:* Tu Marco Castro Villalobos \
      *Fecha:* Marzo 2026 \
      *Asignatura:* Técnicas de Hacking \
    ],
    [
      *Profesor:* Nombre del Profesor \
      *Grupo:* Tu Grupo \
    ]
  )
]

#pagebreak()

// ── ABSTRACT ─────────────────────────────────────────────────
#align(center)[
  #text(size: 13pt, weight: "bold")[Resumen]
]
#v(0.5cm)

// INSTRUCCIONES: Escribe aquí un resumen en lenguaje no técnico
// de 150-200 palabras explicando qué es OSINT y qué encontraste.
// Evita términos técnicos — debe entenderse sin conocimientos previos.

El presente informe recoge los resultados de una investigación de
inteligencia de fuentes abiertas (OSINT) realizada sobre el dominio
*bbva.com*, perteneciente al Banco Bilbao Vizcaya Argentaria (BBVA).
El objetivo de este análisis es mapear la presencia digital pública
de la organización utilizando exclusivamente herramientas y técnicas
de reconocimiento pasivo, es decir, sin interactuar directamente con
los sistemas del objetivo.

A lo largo del informe se documenta la infraestructura tecnológica
visible públicamente, los proveedores de servicios utilizados, la
distribución geográfica de sus servidores, los subdominios y
certificados expuestos, la presencia en redes sociales y ejemplos
de búsquedas avanzadas (dorking) aplicadas al dominio objetivo.

Toda la información recogida procede de fuentes públicas y bases de
datos de acceso libre, sin vulnerar ningún sistema ni acceder a
información privada o confidencial.

#pagebreak()

// ── TABLA DE CONTENIDOS ───────────────────────────────────────
#outline(
  title: "Índice de Contenidos",
  indent: 2em,
)

#pagebreak()

// ── 1. INTRODUCCIÓN ──────────────────────────────────────────
= Introducción

// INSTRUCCIONES: Explica brevemente qué es OSINT, por qué es
// relevante en ciberseguridad y el objetivo de esta práctica.

La inteligencia de fuentes abiertas (OSINT, por sus siglas en inglés)
es una disciplina de la ciberseguridad que consiste en recopilar y
analizar información disponible públicamente sobre un objetivo, con
el fin de construir un mapa detallado de su superficie de ataque
visible.

A diferencia del reconocimiento activo, el reconocimiento pasivo no
genera tráfico hacia los sistemas del objetivo, lo que lo convierte
en una técnica indetectable y completamente legal cuando se aplica
sobre información de acceso público.

El objetivo de esta práctica es aplicar técnicas de reconocimiento
pasivo sobre el dominio *bbva.com* para identificar servicios
expuestos, tecnologías utilizadas, infraestructura de red, activos
digitales y presencia en redes sociales, utilizando exclusivamente
fuentes abiertas.

#pagebreak()

// ── 2. CUERPO PRINCIPAL ───────────────────────────────────────
= Cuerpo Principal

== Metodología

Las herramientas utilizadas para este análisis son exclusivamente
de reconocimiento pasivo. Ninguna de ellas interactúa directamente
con la infraestructura del objetivo:

#table(
  columns: (auto, auto, 1fr),
  inset: 8pt,
  align: left,
  stroke: 0.5pt,
  fill: (col, row) => if row == 0 { luma(220) } else { white },
  [*Herramienta*], [*URL*], [*Uso*],
  [Shodan],        [shodan.io],              [Servicios expuestos, puertos, banners],
  [Censys],        [search.censys.io],       [Certificados SSL, servicios por IP],
  [BuiltWith],     [builtwith.com],          [Stack tecnológico completo],
  [Who.is],        [who.is],                 [Información de registro del dominio],
  [DNSDumpster],   [dnsdumpster.com],        [Mapa DNS, subdominios],
  [crt.sh],        [crt.sh],                 [Certificados SSL, subdominios],
  [MXToolbox],     [mxtoolbox.com],          [Infraestructura de correo],
  [Google Dorks],  [google.com],             [Búsquedas avanzadas indexadas],
)

== Servicios y Tecnologías Expuestas

// INSTRUCCIONES: Pega aquí tus hallazgos de Shodan, BuiltWith
// y Netcraft sobre servicios y tecnologías visibles públicamente.

=== Servidor Web

// Añade tus findings aquí

=== Servicios Detectados

#table(
  columns: (auto, auto, 1fr),
  inset: 8pt,
  align: left,
  stroke: 0.5pt,
  fill: (col, row) => if row == 0 { luma(220) } else { white },
  [*Puerto*], [*Servicio*], [*Detalle*],
  [443],      [HTTPS],      [Principal — CloudFront + nginx],
  [80],       [HTTP],       [Redirige a HTTPS],
  [25],       [SMTP],       [Postfix smtpd — servidor de correo],
)

=== Stack Tecnológico

#table(
  columns: (auto, 1fr),
  inset: 8pt,
  align: left,
  stroke: 0.5pt,
  fill: (col, row) => if row == 0 { luma(220) } else { white },
  [*Categoría*], [*Tecnología detectada*],
  [Servidor web],     [nginx],
  [CDN primario],     [Akamai Edge + EdgeWorkers],
  [CDN secundario],   [Amazon CloudFront],
  [Cloud hosting],    [Amazon AWS EC2 + Google Cloud Platform],
  [CMS (parcial)],    [WordPress],
  [Analítica],        [Adobe Analytics, Google Analytics, Salesforce],
  [Gestión de tags],  [Adobe DTM, Google Tag Manager],
  [Cumplimiento],     [OneTrust / Optanon (GDPR)],
  [Accesibilidad],    [ReadSpeaker],
  [Firmas digitales], [DocuSign],
  [Vídeo],            [YouTube (Privacy Enhanced)],
)

== Infraestructura y Proveedores

=== Información del Dominio

#table(
  columns: (auto, 1fr),
  inset: 8pt,
  align: left,
  stroke: 0.5pt,
  fill: (col, row) => if row == 0 { luma(220) } else { white },
  [*Campo*], [*Valor*],
  [Dominio],      [bbva.com],
  [Registrador],  [Tucows Domains Inc.],
  [Creado],       [14 de agosto de 1997],
  [Actualizado],  [28 de noviembre de 2025],
  [Expira],       [29 de enero de 2027],
  [IP actual],    [23.47.17.190],
  [Servidor DNS], [Akamai DNS (akam.net)],
)

=== Arquitectura de Red

// INSTRUCCIONES: Describe aquí la arquitectura multi-capa
// que encontraste (Akamai + CloudFront + AWS/GCP)

=== Infraestructura de Correo

#table(
  columns: (auto, 1fr),
  inset: 8pt,
  align: left,
  stroke: 0.5pt,
  fill: (col, row) => if row == 0 { luma(220) } else { white },
  [*Componente*], [*Detalle*],
  [Proveedor email],    [Google Workspace (Gmail for Business)],
  [Email transaccional],[Amazon SES],
  [Gateway seguridad],  [Symantec.cloud],
  [Anti-phishing],      [Agari],
  [DMARC],              [✓ Configurado — política: reject],
  [SPF],                [✓ Configurado],
  [DKIM],               [Pendiente verificar],
)

=== Herramientas Internas Detectadas

#table(
  columns: (auto, 1fr),
  inset: 8pt,
  align: left,
  stroke: 0.5pt,
  fill: (col, row) => if row == 0 { luma(220) } else { white },
  [*Herramienta*], [*Uso*],
  [Atlassian Cloud (Jira + Confluence)], [Gestión de proyectos],
  [Workday],   [RRHH, finanzas y nóminas],
  [Miro],      [Colaboración y diseño],
  [DocuSign],  [Firma digital de documentos],
  [Libsyn],    [Plataforma de podcasting],
  [WebEx],     [Videoconferencias],
)

== Huella Digital Geográfica

// INSTRUCCIONES: Describe la distribución geográfica de servidores
// que encontraste en Shodan, Censys y BuiltWith.

#table(
  columns: (auto, auto, 1fr),
  inset: 8pt,
  align: left,
  stroke: 0.5pt,
  fill: (col, row) => if row == 0 { luma(220) } else { white },
  [*País*], [*Hosts*], [*Proveedor / Detalle*],
  [Estados Unidos], [10], [AWS EC2 + Google Cloud — Kansas City],
  [Francia],        [2],  [Amazon CloudFront — París],
  [Alemania],       [1],  [Servidor web — localización confirmada por BuiltWith],
  [Irlanda],        [-],  [Amazon EC2 Ireland Region (cumplimiento GDPR EU)],
  [Turquía],        [-],  [Servidor web detectado por BuiltWith],
  [Australia],      [-],  [Servidor web detectado por BuiltWith],
)

== Exposición de Activos

=== Subdominios Detectados

// INSTRUCCIONES: Añade aquí los subdominios que encuentres
// en crt.sh, DNSDumpster y Shodan

#table(
  columns: (auto, auto, 1fr),
  inset: 8pt,
  align: left,
  stroke: 0.5pt,
  fill: (col, row) => if row == 0 { luma(220) } else { white },
  [*Subdominio*], [*IP*], [*Observación*],
  [preview.catalogs.platform.bbva.com], [35.190.0.156], [GCP — protegido por Google IAP],
  [work.catalogs.platform.bbva.com],    [-],            [Plataforma interna de catálogo],
  // Añade más subdominios aquí
)

=== Certificados SSL

#table(
  columns: (auto, 1fr),
  inset: 8pt,
  align: left,
  stroke: 0.5pt,
  fill: (col, row) => if row == 0 { luma(220) } else { white },
  [*Campo*], [*Detalle*],
  [Emisores],         [Amazon SSL, DigiCert, Google Trust Services (WR3)],
  [HTTPS forzado],    [Sí — SSL by Default],
  [HSTS],             [Activado + subdomains preload],
  [Versiones TLS],    [TLSv1.0 ⚠, TLSv1.1 ⚠, TLSv1.2 ✓, TLSv1.3 ✓],
  [Certs. inválidos], [Detectados en algunos servicios ⚠],
)

== Presencia en Redes Sociales

// INSTRUCCIONES: Añade aquí los resultados de tu búsqueda
// en LinkedIn, Twitter/X, GitHub, YouTube, etc.

#table(
  columns: (auto, auto, 1fr),
  inset: 8pt,
  align: left,
  stroke: 0.5pt,
  fill: (col, row) => if row == 0 { luma(220) } else { white },
  [*Plataforma*], [*Cuenta*], [*Observaciones*],
  [LinkedIn],   [BBVA],  [Añade número de empleados visibles],
  [Twitter/X],  [BBVA],  [Añade hallazgos],
  [GitHub],     [BBVA],  [Añade repositorios públicos encontrados],
  [YouTube],    [BBVA],  [Añade hallazgos],
  [Instagram],  [BBVA],  [Añade hallazgos],
)

== Ejemplos de Dorking

=== Dork 1 — Stack tecnológico expuesto en ofertas de empleo

#rect(
  fill: luma(240),
  stroke: 0.5pt,
  inset: 10pt,
  width: 100%,
)[
  ```
  site:linkedin.com OR site:infojobs.net "BBVA"
  "engineer" "Kubernetes" OR "Terraform" OR "Kafka"
  ```
]

*Objetivo:* Las ofertas de empleo revelan accidentalmente qué
tecnologías internas utiliza BBVA, usando datos de RRHH como
fuente de inteligencia técnica.

*Resultado:* // Describe aquí lo que encontraste

---

=== Dork 2 — Entornos no productivos expuestos

#rect(
  fill: luma(240),
  stroke: 0.5pt,
  inset: 10pt,
  width: 100%,
)[
  ```
  site:bbva.com inurl:dev OR inurl:staging
  OR inurl:uat OR inurl:pre -inurl:preview
  ```
]

*Objetivo:* Localizar entornos de desarrollo o pruebas que no
deberían ser accesibles públicamente, lo que podría revelar
versiones no parcheadas de aplicaciones internas.

*Resultado:* // Describe aquí lo que encontraste

---

=== Dork 3 — Documentación de API indexada

#rect(
  fill: luma(240),
  stroke: 0.5pt,
  inset: 10pt,
  width: 100%,
)[
  ```
  site:bbva.com OR site:bbva.es inurl:api
  OR inurl:swagger OR inurl:docs "authorization"
  OR "token" OR "endpoint"
  ```
]

*Objetivo:* Detectar documentación de APIs o interfaces Swagger
accidentalmente indexadas por Google, lo que podría exponer
endpoints internos o tokens de autenticación.

*Resultado:* // Describe aquí lo que encontraste

#pagebreak()

// ── 3. RESULTADOS ─────────────────────────────────────────────
= Resultados

A continuación se presenta un resumen consolidado de todos los
hallazgos obtenidos durante el proceso de reconocimiento pasivo
sobre el dominio *bbva.com*.

== Resumen de Hallazgos

#table(
  columns: (auto, auto, 1fr),
  inset: 8pt,
  align: left,
  stroke: 0.5pt,
  fill: (col, row) => if row == 0 { luma(220) } else { white },
  [*Categoría*], [*Estado*], [*Detalle*],
  [Dominio],              [✓], [Registrado desde 1997 — Tucows],
  [Servidor web],         [✓], [nginx detrás de Akamai + CloudFront],
  [CDN],                  [✓], [Akamai Edge (primario) + CloudFront],
  [Cloud hosting],        [✓], [AWS EC2 + GCP],
  [Email],                [✓], [Google Workspace + Amazon SES],
  [DMARC],                [✓], [Política reject — protección fuerte],
  [SPF],                  [✓], [Configurado],
  [HSTS],                 [✓], [Activado con subdomains preload],
  [TLS 1.0/1.1],          [⚠], [Versiones obsoletas aún activas],
  [Certs. inválidos],     [⚠], [Detectados en algunos servicios],
  [Yandex verification],  [⚠], [Motor de búsqueda ruso verificado],
  [Subdominios internos], [⚠], [Expuestos vía certificados SSL],
  [Herramientas internas],[⚠], [Atlassian, Workday, Miro detectados],
)

== Hallazgos de Seguridad Relevantes

#table(
  columns: (auto, auto, 1fr),
  inset: 8pt,
  align: left,
  stroke: 0.5pt,
  fill: (col, row) => if row == 0 { luma(220) } else { white },
  [*Hallazgo*], [*Riesgo*], [*Descripción*],
  [TLSv1.0 + TLSv1.1 activos],
    [Medio],
    [Protocolos obsoletos según RFC 8996 (2021). Vulnerables a ataques POODLE y BEAST],
  [Certificados con fechas inválidas],
    [Medio],
    [Algunos servicios presentan certificados expirados o no activos],
  [Subdominios internos expuestos],
    [Bajo],
    [preview.catalogs.platform.bbva.com visible en logs de certificados],
  [Herramientas internas detectadas],
    [Informativo],
    [Stack interno (Atlassian, Workday) identificable mediante análisis pasivo],
  [Verificación Yandex activa],
    [Informativo],
    [Motor de búsqueda ruso con acceso de verificación al dominio],
)

#pagebreak()

// ── 4. CONCLUSIONES ───────────────────────────────────────────
= Conclusiones

// INSTRUCCIONES: Escribe aquí tus conclusiones. Responde a:
// ¿Qué nivel de exposición tiene BBVA?
// ¿Qué es lo más llamativo que encontraste?
// ¿Qué medidas podrían mejorar su seguridad?

El análisis de reconocimiento pasivo realizado sobre *bbva.com*
revela una infraestructura de nivel empresarial madura y bien
gestionada, coherente con el tamaño y la criticidad de una
entidad financiera de ámbito global.

BBVA emplea una estrategia multi-CDN (Akamai + CloudFront) y
multi-cloud (AWS + GCP) que proporciona alta disponibilidad y
distribución geográfica global. La configuración de seguridad
del correo electrónico (DMARC reject + SPF + Agari + Symantec)
es especialmente robusta.

Sin embargo, se han identificado varios hallazgos de interés
desde el punto de vista de la seguridad: la presencia de
protocolos TLS obsoletos en algunos servicios, la exposición de
subdominios internos a través de logs de certificados públicos,
y la detección del stack tecnológico interno mediante análisis
pasivo de fuentes abiertas.

Estos hallazgos, aunque no representan vulnerabilidades críticas
de forma aislada, proporcionan información valiosa que podría
ser utilizada en fases posteriores de un proceso de auditoría
autorizado.

#pagebreak()

// ── 5. BIBLIOGRAFÍA ───────────────────────────────────────────
#bibliography("bibliography.bib", style: "ieee")
