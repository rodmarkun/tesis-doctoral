#import "lib/phd-unex.typ": phd-unex, show-keywords, table-of-contents, header, appendices

#let lang = "en" // Idioma del documento: "es" o "en"

// Document configuration
#show: phd-unex.with(
  lang: lang,
  font: "TeX Gyre Termes", // Para cambiar la fuente del documento (el editor online necesita que se añadan los ficheros de la fuente para que funcione)
  show-minitoc: false, // Para ocultar el índice en cada capítulo
  author: "Pablo Rodríguez Martín",
  program: "Tecnologías Informáticas (TIN)",
  title: "From Simulation to Prediction to Action: A Proactive Framework for Energy-Aware Microservice Management in the Computing Continuum",
  keywords: "", // Dejar vacío para cumplir lo especificado para tesis de la UEx
  director: "Dr. José Javier Berrocal Olmeda",
  //is-director-female: true, // Para cambiar la etiqueta de la portada a "Directora"
  codirector: "Dr. Sergio Laso Mangas", // Para incluir un co-director en la portada si hay
  //is-codirector-female: true, // Para cambiar la etiqueta de la portada a "Co-Directora"
)

// Los capítulos iniciales no deben aparecer en el índice
#set heading(outlined: false)

#set par(first-line-indent: (amount: 1.5em, all: false)) // Para añadir sangría al documento si se desea

#[
  #set text(lang: "es")
  = Agradecimientos

  DEDICATORIAS DEL TRABAJO (Opcional)
]

#[
  #set text(lang: "es")
  = Resumen

  El Computing Continuum complementa el _cloud_ con recursos de las capas _fog_ y _edge_ para reducir la latencia, preservar la localidad de los datos y mejorar la eficiencia energética. Sin embargo, materializar estos beneficios requiere aplicaciones basadas en microservicios cuya ubicación, escalado y migración se adapten de forma continua a nodos heterogéneos y con recursos limitados sometidos a cargas de trabajo volátiles. La práctica actual presenta tres carencias estructurales: la dificultad de evaluar arquitecturas del continuum de manera realista antes de su despliegue, la ausencia de predictores que capturen conjuntamente la dinámica de la CPU y el consumo energético (incluyendo picos abruptos), y el predominio de estrategias de orquestación reactivas que solo actúan cuando la telemetría revela la degradación. Esta tesis, presentada como un compendio de tres publicaciones revisadas por pares, aborda estas carencias mediante una línea de trabajo coherente. (1) El *Computing Continuum Simulator* (CCSIM) proporciona un entorno _SaaS_ para definir, desplegar y evaluar arquitecturas _edge–fog–cloud_ personalizables e integradas en flujos de CI/CD, permitiendo una evaluación realista de la calidad de servicio con un coste acotado. (2) El *Microservice Energy and Workload Forecaster* (MEWF) combina arquitecturas Bi-LSTM, capas convolucionales y una función de pérdida personalizada con conocimiento matemático previo para predecir de forma conjunta el uso de CPU y el consumo energético de los nodos _edge_, mejorando la precisión hasta un 55% respecto a referencias del estado del arte y capturando fielmente fluctuaciones abruptas. (3) El *Adaptive Resource-Aware Predictive Orchestrator* (ARAPO) explota dichas predicciones en un bucle de control en el borde que combina predicción local por servicio, calibración a nivel de nodo, un modelo CPU-a-potencia y migraciones con doble umbral acompañadas de comprobaciones de salud, _rollback_ y periodos de enfriamiento. Evaluado en un escenario de referencia hospitalario realista, ARAPO reduce el tiempo de sobrecarga del 28,4% al 4,5% y el consumo energético durante la sobrecarga al 14,9% de la línea base reactiva, alcanzando las predicciones a nivel de nodo un $R^2$ de hasta 0,86 y el modelo de potencia un MAE tan bajo como 0,40~W. En conjunto, las tres contribuciones establecen una base evaluable, predecible y sostenible para la gestión proactiva de microservicios en el Computing Continuum.

  #par(first-line-indent: 0em)[
    *Palabras clave*: Computing Continuum, _edge computing_, _fog computing_, microservicios, orquestación predictiva, consumo energético, eficiencia energética, predicción de carga de trabajo, aprendizaje profundo, Bi-LSTM, migración de microservicios, simulación, calidad de servicio, sostenibilidad, IoT.
  ]
]

#[
  #set text(lang: "en")
  = Abstract

  The Computing Continuum complements the cloud with fog and edge resources to reduce latency, preserve data locality, and improve energy efficiency. Realizing these benefits, however, requires microservice-based applications whose placement, scaling, and migration are continuously adapted to heterogeneous, resource-constrained nodes under volatile workloads. Existing practice faces three structural gaps: the difficulty of evaluating continuum architectures realistically before deployment, the lack of predictors that jointly capture CPU dynamics and energy consumption (including abrupt peaks), and the dominance of reactive orchestration strategies that act only after telemetry reveals degradation. This thesis, presented as a compendium of three peer-reviewed publications, addresses these gaps in a coherent pipeline. (1) The *Computing Continuum Simulator* (CCSIM) provides a SaaS framework to define, deploy, and evaluate customizable edge–fog–cloud architectures integrated with CI/CD workflows, enabling realistic QoS assessment with bounded cost. (2) The *Microservice Energy and Workload Forecaster* (MEWF) combines Bi-LSTM architectures, convolutional layers, and a custom loss function with prior mathematical knowledge to jointly predict CPU usage and energy consumption of edge nodes, improving precision by up to 55% over state-of-the-art baselines and reliably capturing abrupt fluctuations. (3) The *Adaptive Resource-Aware Predictive Orchestrator* (ARAPO) exploits such forecasts in an edge-side control loop that combines per-service local prediction, node-level calibration, a CPU-to-power model, and dual-threshold migration with health checks, rollback, and cooldown. Evaluated on a realistic hospital reference scenario, ARAPO reduces overload time from 28.4% to 4.5% and energy during overload to 14.9% of the reactive baseline, with node-level forecasts reaching $R^2$ up to 0.86 and a power model MAE as low as 0.40~W. Together, the three contributions establish an evaluable, predictable, and sustainable foundation for proactive microservice management across the Computing Continuum.

  #par(first-line-indent: 0em)[
    *Keywords*: Computing Continuum, edge computing, fog computing, microservices, predictive orchestration, energy consumption, energy efficiency, workload prediction, deep learning, Bi-LSTM, microservice migration, simulation, quality of service, sustainability, IoT.
  ]
]


#pagebreak(to: "odd")


// Se cambia el estilo de página para los índices
#set page(numbering:"I")
#counter(page).update(1)

// Índices
#table-of-contents(
  //tables: false, // Para ocultar el índice de tablas
  //figures: false, // Para ocultar el índice de figuras
)


// Se establece el estilo de las páginas y capítulos, asegurando que estos últimos aparezcan en el índice
#set heading(
  numbering: "1.1.",
  outlined: true,
)

#set page(
  numbering:"1",
  header: header()
)
#counter(page).update(1)


// Capítulos

#include "chapters/01_introduccion.typ"

#include "chapters/02_objetivos.typ"

#include "chapters/03-XX_papers.typ"

#include "chapters/07_conclusiones_y_trabajos_futuros.typ"

#pagebreak(to: "odd")

// Anexos
#show: appendices.with(
  lang: lang,
  //appendices-page: false
)

#include "appendices/01_ejemplo_de_anexo.typ"

#pagebreak(to: "odd")

// Bibliografía
#set page(numbering:none, header: none)
#bibliography("LocalBibliography.bib")