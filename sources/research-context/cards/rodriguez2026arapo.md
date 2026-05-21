# rodriguez2026arapo — Predictively controlling the computing continuum with distributed energy-aware orchestration

- DOI/URL: https://doi.org/10.1016/j.sysarc.2026.103752
- Local file: `papers/1-s2.0-S1383762126000706-main.pdf`
- Accessed locally: 2026-05-17
- Where read: PDF page 1, abstract and introduction

## Excerpts

### Excerpt 1 — Reactive orchestration and bursty workloads

> Distributing microservices across the Computing Continuum reduces latency and preserves data locality but introduces management complexity on heterogeneous, resource-constrained edge nodes. Traditional reactive orchestration triggers only after saturation occurs. Under bursty or high-density workloads, this latency leads to service degradation, instability, and inefficient energy usage.

Supports:

- Computing Continuum microservice deployment reduces latency and preserves data locality.
- It introduces management complexity on heterogeneous, resource-constrained edge nodes.
- Reactive orchestration acts after saturation and can be late under bursty/high-density workloads.
- Late reactive action can lead to service degradation, instability, and inefficient energy usage.

Verdict: `DIRECT` for claims about this paper's framing and motivation. Use carefully in Research Context because it is one of the thesis papers; prefer external related work for general state-of-the-art claims where possible.

### Excerpt 2 — Continuum, microservices, and healthcare motivation

> The Computing Continuum paradigm complements the cloud with user-proximate computing resources in fog and edge layers, reducing latency, improving resilience, and decreasing energy consumption in distributed applications [1]. The Computing Continuum provides heterogeneous computing resources distributed throughout the network. Thus, to benefit from the decreased latency of the lower layers of the Continuum as well as the increased computational capacity of the higher layers, a software architecture that allows applications to be distributed is necessary. A Microservices Architecture fits naturally into this context due to its modularity, independent deployment, and ability to bring components closer to the point of use [2]. These benefits are especially important in critical domains, such as healthcare, where availability, privacy, and response times are stringent.

Supports:

- Computing Continuum complements cloud with fog/edge resources.
- It is heterogeneous and distributed through the network.
- Microservices fit this setting because of modularity and independent deployment.
- Healthcare is a motivating critical domain with availability, privacy, and response-time constraints.

Verdict: `DIRECT` as paper framing; better used as bridge to external citations `[1]`, `[2]`, `[3]` in the paper's own reference list.

## Safe manuscript uses

- “The Computing Continuum extends cloud-centric deployment with fog and edge resources closer to users and data sources, but the resulting infrastructure is heterogeneous and distributed.”
- “Microservice architectures are a natural implementation model for continuum applications because independently deployable components can be placed closer to the point of use.”
- “Reactive orchestration is structurally late under bursty workloads because actions are triggered only after saturation is observed.”

## Unsafe / do not claim from this source alone

- Do not use this paper alone to prove the whole field has adopted microservices.
- Do not use this paper alone as an external state-of-the-art survey; it is one of the thesis contributions.
- Do not generalize the numerical ARAPO results beyond the specific evaluated scenarios.
