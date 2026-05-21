# Research Context evidence ledger

This file records the direct excerpts used to draft `chapters/01_introduccion.typ` → `Research Context`. Sources were converted to Markdown under `sources/md/` with PyMuPDF4LLM, and selected excerpts were checked against local PDFs with PyMuPDF where possible.

## `dustdar2023continuum` — On Distributed Computing Continuum Systems

- Local PDF: `sources/raw/dustdar2023.pdf`
- Checked page: 1

> This article presents our vision on the need of developing new managing technologies to harness distributed “computing continuum” systems. These systems are concurrently executed in multiple computing tiers: Cloud, Fog, Edge and IoT. This simple idea develops manifold challenges due to the inherent complexity inherited from the underlying infrastructures of these systems. This makes inappropriate the use of current methodologies for managing Internet distributed systems...

Supports: continuum spans cloud/fog/edge/IoT tiers; management requires new methods because of infrastructure complexity.

## `ullah2023orchestration` — Orchestration in the Cloud-to-Things compute continuum

- Local PDF: `sources/raw/s13677-023-00516-5.pdf`
- Checked page: 1

> These IoT use cases often require simultaneous access to geographically distributed arrays of sensors, heterogeneous remote, local as well as multi-cloud computational resources. This gives birth to the extended Cloud-to-Things computing paradigm. The emergence of this new paradigm raised the quintessential need to extend the orchestration requirements (i.e., the automated deployment and run-time management) of applications from the centralised cloud-only environment to the entire spectrum of resources in the Cloud-to-Things continuum.

Supports: IoT applications span sensors and heterogeneous resources; orchestration must extend from cloud-only to the full continuum.

## `belcastro2025edgecloud` — Navigating the Edge-Cloud Continuum

- Local PDF: `sources/raw/2506.02003v1.pdf`
- Checked page: 1

> The edge-cloud continuum has emerged as a transformative paradigm that meets the growing demand for low-latency, scalable, end-to-end service delivery by integrating decentralized edge resources with centralized cloud infrastructures. Driven by the exponential growth of IoT-generated data and the need for real-time responsiveness, this continuum features multi-layered architectures. However, its adoption is hindered by infrastructural challenges, fragmented standards, and limited guidance for developers and researchers.

Supports: edge-cloud continuum integrates decentralized edge with centralized cloud; adoption remains difficult due to infrastructure, standards, and guidance gaps.

## `amin2021edgehealthcare` — Edge Intelligence and Internet of Things in Healthcare

- Local PDF: `sources/raw/amin2021.pdf`
- Checked page: 1

> Along with 5G and state-of-the-art smart Internet of Things (IoT) sensors, edge computing provides intelligent, real-time healthcare solutions that satisfy energy consumption and latency criteria.

Supports: healthcare is a motivating domain for edge computing because it needs real-time, latency- and energy-aware processing.

## `hartmann2022edgehealthcare` — Edge computing in smart health care systems

- Local PDF: `sources/raw/hartmann2019.pdf`
- Checked page: 1

> For the latency and energy efficiency requirements to be met for a real-time collection and analysis of health data, an edge computing environment is the answer, combined with 5G speeds and modern computing techniques.

Supports: real-time healthcare data collection/analysis motivates edge computing under latency and energy constraints.

## `perezabreu2020simulators` — Comparative analysis of simulators for the Cloud to Fog Continuum

- Local PDF: `sources/raw/perezabreu2020.pdf`
- Checked page: 3 plus Markdown extraction for continuation

> Testing in real-world working infrastructures or scenarios is not practical, since one failure during the experiment could impact not only other tests, but also running services and applications. Thus, isolated environments are needed before launching novel solutions to the real-world. Creating a testbed for this kind of scenarios could carry high costs since there are many different devices and communication links involved, so this is not always a viable option. Simulation represents a solution to evaluate the proposed mechanisms and procedures during an early stage in their development.

Supports: realistic continuum experimentation can be risky/costly; simulation supports early evaluation.

## `feng2024workload` — Application-Oriented Cloud Workload Prediction

- Local PDF: `sources/raw/Application-Oriented_Cloud_Workload_Prediction_A_Survey_and_New_Perspectives.pdf`
- Checked page: 1

> Workload prediction is critical in enabling proactive resource management of cloud applications. Accurate workload prediction is valuable for cloud users and providers as it can effectively guide many practices, such as performance assurance, cost reduction, and energy consumption optimization. However, cloud workload prediction is highly challenging due to the complexity and dynamics of workloads...

Supports: workload prediction enables proactive management and is relevant to performance, cost, and energy; workload dynamics make prediction difficult.

## `radovanovic2022power` — Power Modeling for Effective Datacenter Planning and Compute Management

- Local PDF: `sources/raw/radovanovic2022.pdf`
- Checked page: 1

> Accurate mapping of datacenter resource usage (CPU, RAM, etc.) and hardware configurations (servers, accelerators, etc.) to its power consumption is necessary for efficient long-term infrastructure planning and real-time compute load management.

Supports: resource-to-power modeling is necessary for planning and real-time load management.

## `calagna2024statefulmigration` — Robust Migration of Stateful Edge Microservices

- Local PDF: `sources/raw/Design_Modeling_and_Implementation_of_Robust_Migration_of_Stateful_Edge_Microservices.pdf`
- Checked page: 1

> Stateful migration has emerged as the key solution to support latency-sensitive microservices at the edge while ensuring a satisfying experience for mobile users. In this paper, we address two relevant issues affecting stateful migration, namely, the migration of containerized microservices and that of the associated data connection.

Supports: stateful migration is important for latency-sensitive edge microservices; migration must account for containers and data connections.

## `wang2022deepscaling` — DeepScaling

- Local PDF: `sources/raw/3542929.3563469.pdf`
- Checked page: 3

> Most traditional autoscaling approaches are rule-based reactive approaches, which scale the service resources based on specific events. For these approaches, the key goal is to find a proper threshold value that triggers the scaling mechanism, such as a fixed CPU utilization threshold or an average response time (RT). The rule-based autoscaling approach requires empirical experience, which is difficult to scale.

Supports: traditional autoscaling is often rule-based/reactive and threshold-driven; threshold selection relies on empirical experience.

## `rodriguez2025ccsim` — Computing Continuum Simulator

- Local PDF: `sources/raw/1-s2.0-S2352711025001232-main.pdf`
- Checked page: 1

> Evaluating the performance and reliability of continuum architectures is challenging due to the complexity and high costs of setting up customizable and scalable near-realistic multi-layered environments. To address these challenges, we introduce the Computing Continuum Simulator framework, specifically designed to evaluate the deployment architecture – both physical and logical – of continuum environments.

Supports: CCSIM addresses the evaluation gap for near-realistic continuum architectures.

## `laso2025mewf` — MEWF

- Local PDF: `sources/raw/1-s2.0-S2210537925000083-main.pdf`
- Checked page: 1

> However, as the application takes time to be deployed, the chosen deployment is outdated once it is applied through the network, as workloads change over time. To address this practical engineering challenge and plan deployments that foresee changes in energy consumption and workload, predictive solutions are needed.

Supports: workload changes can make deployment decisions stale; predictive CPU/energy solutions are needed.

## `rodriguez2026arapo` — ARAPO

- Local PDF: `sources/raw/1-s2.0-S1383762126000706-main.pdf`
- Checked page: 1

> Traditional reactive orchestration triggers only after saturation occurs. Under bursty or high-density workloads, this latency leads to service degradation, instability, and inefficient energy usage.

Supports: reactive orchestration is late under bursty/high-density workloads; predictive orchestration is motivated.


## Additional excerpts used for expanded Research Context

### `dustdar2023continuum` — management methodology gap

- Local Markdown: `sources/md/dustdar2023.md`
- Checked lines: 18--22 in Markdown extraction

> This article presents our vision on the need of developing new managing technologies to harness distributed “computing continuum” systems. These systems are concurrently executed in multiple computing tiers: Cloud, Fog, Edge and IoT. This simple idea develops manifold challenges due to the inherent complexity inherited from the underlying infrastructures of these systems. This makes inappropriate the use of current methodologies for managing Internet distributed systems...

Supports: expansion of why the continuum is not only a placement change but a management-methodology problem.

### `belcastro2025edgecloud` — adoption and developer guidance gap

- Local Markdown: `sources/md/2506.02003v1.md`
- Checked lines: 15--23 in Markdown extraction

> The edge-cloud continuum has emerged as a transformative paradigm that meets the growing demand for low-latency, scalable, end to-end service delivery by integrating decentralized edge resources with centralized cloud infrastructures... its adoption is hindered by infrastructural challenges, fragmented standards, and limited guidance for developers and researchers.

Supports: adoption gap and need for operational/development support.

### `calagna2024statefulmigration` — stateful migration constraints

- Local Markdown: `sources/md/Design_Modeling_and_Implementation_of_Robust_Migration_of_Stateful_Edge_Microservices.md`
- Checked lines: 11--16 in Markdown extraction

> Stateful migration has emerged as the key solution to support latency-sensitive microservices at the edge... [including] the migration of containerized microservices and that of the associated data connection.

Supports: explanation that microservice migration is constrained by service state and data connections, not only resource availability.

### `amin2021edgehealthcare` — healthcare criticality and cloud limitations

- Local Markdown: `sources/md/amin2021.md`
- Checked lines: 76--119 in Markdown extraction

> For critical medical IoT-based applications that require higher accuracy, real-time responses, and robust behavior, cloud-based architectures can have a significantly adverse impact in cases of network failure or bandwidth delay...

Supports: healthcare as a reference domain where latency, robustness and local processing requirements are concrete.

### `enokido2014power` — server power model and server selection

- Local Markdown: `sources/md/enokido2014.md`
- Checked lines: 15--24 in Markdown extraction

> Cooling devices, such as fans, consume the electric power in addition to the CPU of a server... the total power consumption of a server depends on not only computational devices such as a CPU, but also cooling devices... It is critical to discuss how to select a server for each request issued by a client in order to not only achieve performance objectives, but also reduce the total power consumption of a system...

Supports: energy-aware placement needs a resource-to-power model and cannot rely on CPU load alone.

### `wang2022deepscaling` — threshold limitations

- Local Markdown: `sources/md/3542929.3563469.md`
- Checked lines: 139--152 in Markdown extraction

> Rule-based autoscaling schemes use static upper and lower thresholds for certain system performance metrics... The key limitation of rule-based autoscaling schemes is that they require significant domain knowledge from experts to set thresholds appropriately.

Supports: expanded explanation of why reactive threshold control is difficult to scale across microservices.


## Newly added sources used for source-dense Research Context revision

### `beckman2020continuum` — Computing continuum as an emergent, hard-to-coordinate system

- Local PDF: `sources/raw/beckman2020.pdf`
- Local Markdown: `sources/md/beckman2020.md`
- Checked lines: 28--46 and 83--114 in Markdown extraction

> Despite our increasing dependence on this massive, interconnected system of systems in nearly every aspect of our social, political, economic, and cultural lives, we lack ways to analyze its emergent properties, specify its operating constraints, or coordinate its behavior.

> ...these components vary dramatically in capabilities and numbers but in aggregate define a complex collective that we call the “computing continuum.”

Supports: the continuum is a heterogeneous system-of-systems whose emergent behaviour and coordination are management problems.

### `aldulaimy2024computingcontinuum` — from IoT to cloud and integration challenges

- Local PDF: `sources/raw/main.pdf`
- Local Markdown: `sources/md/main.md`
- Checked lines: 69--72 in Markdown extraction

> Instead of only relying on cloud computing, leveraging and integrating resources at different layers (like IoT, edge, and cloud) is necessary to form and utilize a computing continuum. The layers’ integration in the computing continuum offers a wide range of innovative services, but it introduces new challenges (e.g., monitoring performance and ensuring security) that need to be investigated.

Supports: cloud-only computing is insufficient for some new applications; integrated IoT/edge/cloud resources form the continuum and introduce operational challenges.

### `donta2023dccs` — Distributed Computing Continuum Systems definition and open challenges

- Local PDF: `sources/raw/computers-12-00198.pdf`
- Local Markdown: `sources/md/computers-12-00198.md`
- Checked lines: 21--31 and 135--148 in Markdown extraction

> Distributed computing continuum systems (DCCSs) are unleashing the era of a computing paradigm that unifies various computing resources, including cloud, fog/edge computing, the Internet of Things (IoT), and mobile devices into a seamless and integrated continuum.

> ...the cloud can be used for heavy computation tasks, the edge for real-time processing, and the fog for local data aggregation... the overall performance is improved... in terms of different metrics such as optimized processing power, latency, energy efficiency, and overall system cost.

Supports: DCCS unifies heterogeneous compute tiers and motivates reasoning about latency, energy efficiency and cost across them.
