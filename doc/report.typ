#set document(
  title: "Informe de Reconocimiento Pasivo — OSINT: bbva.com",
  author: "Marco Castro",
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
      *Autor:* Juan Marco Castro Villalobos \
      *Fecha:* Marzo 2026 \
      *Asignatura:* Técnicas de Hacking \
    ],
    [
      *Profesor:* Alfredo Robledano Abasolo \
      
    ]
  )
]

#pagebreak()

#align(center)[
  #text(size: 13pt, weight: "bold")[Resumen]
]
#v(0.5cm)


El presente trabajo recoge los resultados de un análisis de inteligencia de fuentes abiertas (OSINT) realizado sobre el dominio bbva.com, perteneciente al Banco Bilbao Vizcaya Argentaria (BBVA). Para llevarlo a cabo se han utilizado diversas herramientas de reconocimiento pasivo, algunas de ellas planificadas desde el inicio de la investigación y otras descubiertas a lo largo del proceso.
Durante la investigación se han podido identificar numerosos servicios que BBVA utiliza para la gestión de su infraestructura digital, entre los que destacan proveedores como Google Cloud Platform y Akamai, este último actuando como proveedor principal de DNS y CDN. Asimismo, se han detectado herramientas internas de gestión empresarial, configuraciones de seguridad del correo electrónico y una distribución geográfica de servidores a nivel global.
Resulta especialmente llamativo cómo, a través de fuentes completamente públicas y sin interactuar directamente con ningún sistema, es posible construir un mapa detallado de la infraestructura de una organización tan grande como BBVA, lo que pone de manifiesto la importancia del reconocimiento pasivo como primera fase de cualquier auditoría de seguridad.

#pagebreak()


#outline(
  title: "Índice de Contenidos",
  indent: 2em,
)

#pagebreak()

= Introducción

Uno de los principales activos de las empresas y organizaciones en la actualidad es su información. A lo largo de la historia hemos podido observar cómo los datos se han convertido en uno de los recursos más valiosos para cualquier organización, independientemente de su tamaño o sector. Si bien es cierto que las técnicas para proteger dicha información han evolucionado enormemente — desde medidas de seguridad física hasta algoritmos de cifrado considerados inquebrantables hoy en día — esto no garantiza por completo que información relativa a una organización permanezca inaccesible. La seguridad de la información es un concepto amplio que va mucho más allá de aplicar un cifrado y dar el problema por resuelto.
A lo largo del tiempo, de manera paralela al desarrollo de tecnologías e infraestructuras digitales, también han surgido metodologías y herramientas orientadas a la recopilación de datos e información sobre objetivos específicos. Esto puede deberse a filtraciones de datos, configuraciones incorrectas o simplemente a información que la propia organización expone públicamente sin ser consciente de ello.
Entre las prácticas más relevantes en este ámbito destaca el Open Source Intelligence (OSINT), una metodología basada en la investigación y recopilación de información sobre un objetivo haciendo uso exclusivo de fuentes públicas y abiertas disponibles en Internet, tales como redes sociales, bases de datos públicas, registros de dominios, medios de comunicación, documentos indexados y filtraciones de datos. El OSINT es especialmente relevante porque constituye una de las primeras fases legales de cualquier auditoría de seguridad, permitiendo obtener información valiosa sobre cómo una organización gestiona sus recursos públicos: desde los proveedores de servicios que utiliza, hasta los rangos de direcciones IP asociadas a su dominio, los servidores de correo electrónico, los certificados SSL o los servicios web expuestos, todo ello sin interactuar directamente con los sistemas del objetivo.
El presente trabajo tiene como objetivo la realización de un análisis OSINT sobre el dominio bbva.com, perteneciente al Banco Bilbao Vizcaya Argentaria (BBVA), empresa del IBEX 35 perteneciente al sector bancario. La elección de BBVA como objetivo de estudio responde al interés por conocer cómo una entidad financiera de alto renombre gestiona su infraestructura digital pública, un área que por la criticidad del sector resulta especialmente interesante desde el punto de vista de la ciberseguridad.
A lo largo de la investigación se han utilizado herramientas de recopilación pasiva de información como Shodan, Censys, BuiltWith, Netcraft, DNSDumpster, VirusTotal e IPinfo, además de la metodología de dorking mediante búsquedas avanzadas en Google. Gracias a estas herramientas ha sido posible construir un mapa detallado de la infraestructura pública del dominio, incluyendo rangos de direcciones IP, puertos abiertos, geolocalización de servidores, proveedores de servicios, certificados SSL, información de registro del dominio y perfiles públicos de empleados, entre otros hallazgos.

#pagebreak()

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

#figure(
  image("images/shodan_summary1.png", width: 90%),
  caption: [Resultado de busqueda en Shodan para bbva.com],
)

#figure(
  image("images/shodan_detail1.png", width: 90%),
  caption: [Resultado de busqueda especifica en Shodan para bbva.com],
)


=== Servidor Web

#figure(
  image("images/shodan_summary.png", width: 90%),
  caption: [Resultados de búsqueda en Netcraft para bbva.com],
)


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

#figure(
  image("images/builtwith1.png", width: 90%),
  caption: [Resultados de búsqueda en builtwith para bbva.com],
)

== Infraestructura y Proveedores

#figure(
  image("images/whoisdominio.png", width: 90%),
  caption: [Resultados de búsqueda en who.is para bbva.com],
)

#figure(
  image("images/mxtoolbox.png", width: 90%),
  caption: [Resultados de búsqueda en MXToolbox para bbva.com],
)

#figure(
  image("images/builtwithproveedoreshost.png", width: 90%),
  caption: [Resultados de búsqueda en builtwith para bbva.com],
)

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

#figure(
  image("images/netcraftips.png", width: 90%),
  caption: [Resultados de búsqueda en Netcraft para bbva.com],
)


=== Infraestructura de Correo

#figure(
  image("images/correosbybuiltwith.png", width: 90%),
  caption: [Resultados de primer escaneo ha BBVA.com],
)
#figure(
  image("images/correosbybuiltwith2.png", width: 90%),
  caption: [Resultado completo de búsqueda en builtwith para bbva.com],
)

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

#figure(
  image("images/huelladigital.png", width: 90%),
  caption: [Resultados de búsqueda en Netcrdnsdumpster para bbva.com],
)
#figure(
  image("images/huelladigital2.png", width: 90%),
  caption: [Resultados de búsqueda en Netcraft para bbva.com],
)

#figure(
  image("images/huelladigital35.png", width: 90%),
  caption: [Resultados de IP encontrada en SHODAN, ahora analizada en IPinfo para bbva.com],
)
#figure(
  image("images/content.png", width: 90%),
  caption: [Resultados de búsqueda en Netcraft para bbva.com],
)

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

#figure(
  image("images/certificados.png", width: 90%),
  caption: [Resultados de búsqueda en cencys para bbva.com],
)

#figure(
  image("images/certificados2.png", width: 90%),
  caption: [Resultados de búsqueda en Netcraft para bbva.com],
)
=== Subdominios Detectados


#table(
  columns: (auto, auto, 1fr),
  inset: 8pt,
  align: left,
  stroke: 0.5pt,
  fill: (col, row) => if row == 0 { luma(220) } else { white },
  [*Subdominio*], [*IP*], [*Observación*],
  [preview.catalogs.platform.bbva.com], [35.190.0.156], [GCP — protegido por Google IAP],
  [work.catalogs.platform.bbva.com],    [-],            [Plataforma interna de catálogo],
 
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
  [Versiones TLS],    [TLSv1.0, TLSv1.1, TLSv1.2, TLSv1.3],
  [Certs. inválidos], [Detectados en algunos servicios],
)

== Presencia en Redes Sociales


#table(
  columns: (auto, auto, 1fr),
  inset: 8pt,
  align: left,
  stroke: 0.5pt,
  fill: (col, row) => if row == 0 { luma(220) } else { white },
  [*Plataforma*], [*Cuenta*], [*Observaciones*],
  [LinkedIn],   [BBVA],  [Añade número de empleados visibles +100.000],
  [Twitter/X],  [BBVA],  [Informacion no relevante--],
  [GitHub],     [BBVA],  [ repositorios públicos encontrados],
  [YouTube],    [BBVA],  [Informacion no relevante--],
  [Instagram],  [BBVA],  [Informacion no relevante--],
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

*Resultado:* 
#figure(
  image("images/dorkin1.png")
)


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

*Resultado:* 
#figure(
  image("images/dorkinw.png")
)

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

*Resultado:* 

#figure(
  image("images/dorkin4.png")
)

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
  [TLS 1.0/1.1],          [.], [Versiones obsoletas aún activas],
  [Certs. inválidos],     [.], [Detectados en algunos servicios],
  [Yandex verification],  [.], [Motor de búsqueda ruso verificado],
  [Subdominios internos], [.], [Expuestos vía certificados SSL],
  [Herramientas internas],[.], [Atlassian, Workday, Miro detectados],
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

= Conclusiones



A lo largo de este trabajo se ha podido demostrar que el OSINT es una metodología tremendamente poderosa, y que con el simple uso de herramientas públicas y accesibles para cualquier persona es posible construir un mapa bastante detallado de la infraestructura digital de una organización tan grande como BBVA, todo ello sin haber interactuado directamente con ninguno de sus sistemas.
En base a los resultados obtenidos, se puede concluir que BBVA gestiona su dominio con una infraestructura de nivel empresarial muy madura. La organización hace uso de una estrategia multi-CDN apoyada en Akamai como proveedor principal a nivel de DNS y CloudFront de Amazon como capa secundaria, combinada con una infraestructura multi-cloud que integra tanto Amazon Web Services como Google Cloud Platform. Esta arquitectura por capas refleja una clara voluntad de alta disponibilidad, rendimiento global y redundancia, algo completamente coherente con las necesidades de una entidad financiera de su envergadura.
Desde el punto de vista de la seguridad del correo electrónico, BBVA presenta una configuración robusta, con políticas DMARC de tipo reject, SPF configurado y herramientas especializadas como Agari y Symantec para la protección contra phishing y amenazas externas. Esto indica que la organización es consciente de los riesgos asociados a la suplantación de identidad por correo electrónico, algo crítico en el sector bancario.
Sin embargo, no todo son puntos positivos. Durante la investigación se han identificado varios hallazgos que merecen atención: la presencia de versiones obsoletas de TLS (1.0 y 1.1) aún activas en algunos servicios, la existencia de certificados SSL con fechas inválidas en determinados hosts, y la exposición de subdominios internos a través de los logs públicos de certificados. Estos hallazgos, aunque no representan vulnerabilidades críticas de manera aislada, proporcionan información que podría ser aprovechada en fases posteriores de un proceso de auditoría.
Finalmente, este trabajo pone de manifiesto algo que considero especialmente relevante: la cantidad de información que una organización expone públicamente sin ser completamente consciente de ello. La gestión de la huella digital no es solo una cuestión técnica, sino también estratégica. Conocer qué información es visible desde fuera es el primer paso para poder protegerla, y el OSINT es precisamente la herramienta que nos permite verlo desde la perspectiva de un tercero.
#pagebreak()

#bibliography("bibliography.bib", style: "ieee", full: true)
