A Comparative Analysis of Simulators for the Cloud to Fog Continuum

# Journal Pre-proof


A Comparative Analysis of Simulators for the Cloud to Fog
Continuum


David Abreu Perez, Karima Velasquez, Marilia Curado,
Edmundo Monteiro


PII: S1569-190X(19)30160-1
DOI: [https://doi.org/10.1016/j.simpat.2019.102029](https://doi.org/10.1016/j.simpat.2019.102029)
Reference: SIMPAT 102029


To appear in: _Simulation Modelling Practice and Theory_


Please cite this article as: David Abreu Perez, Karima Velasquez, Marilia Curado, Edmundo Monteiro,
A Comparative Analysis of Simulators for the Cloud to Fog Continuum, _Simulation Modelling Practice_
_and Theory_ [(2019), doi: https://doi.org/10.1016/j.simpat.2019.102029](https://doi.org/10.1016/j.simpat.2019.102029)


This is a PDF file of an article that has undergone enhancements after acceptance, such as the addition
of a cover page and metadata, and formatting for readability, but it is not yet the definitive version of
record. This version will undergo additional copyediting, typesetting and review before it is published
in its final form, but we are providing this version to give early visibility of the article. Please note that,
during the production process, errors may be discovered which could affect the content, and all legal
disclaimers that apply to the journal pertain.


© 2019 Published by Elsevier B.V.


## A Comparative Analysis of Simulators for the Cloud to Fog Continuum

David Perez Abreu [a,] _[∗]_, Karima Velasquez [a], Marilia Curado [a], Edmundo
Monteiro [a]


_a_ _Centre for Informatics and Systems, Department of Informatics Engineering,_
_University of Coimbra, Polo II, Pinhal de Marrocos, 3030-290, Coimbra Portugal_


**1. Introduction**


In past years, storage, computing, and network management had been pushed


towards the Cloud. The proliferation of mobile and smart devices (e.g., smart

_∗_ Corresponding author
_Email addresses:_ `dabreu@dei.uc.pt` (David Perez Abreu ), `kcastro@dei.uc.pt` (Karima
Velasquez), `marilia@dei.uc.pt` (Marilia Curado), `edmundo@dei.uc.pt` (Edmundo Monteiro)


_Preprint submitted to Modeling and Simulation of Fog Computing_ _November 23, 2019_


phones, tablets, sensors, actuators), as well as the advent of newer services and


applications, especially with the emergence of the Internet of Things (IoT), have


introduced new challenges regarding how to deal with the substantial amount


of data generated and consumed at the Edge of the service and communication


infrastructure [1]. The technological developments have brought the tasks men

tioned above (i.e., storage, computing, and management) closer to the end-user


in order to provide lower latency, mobility support, and location awareness. To


This inherently creates a more complex scenario to deploy application mod

ules and services and to manage the resources in general. Novel mechanisms


and procedures, specifically designed for the Cloud to Fog continuum are needed


to exploit the characteristics of the Edge of the communication infrastructure,


such as low-latency [4]. To evaluate the correctness and performance of these


novel mechanisms and procedures, an evaluation must be carried out. Testing in


real-world working infrastructures or scenarios is not practical, since one failure


2


during the experiment could impact not only other tests, but also running ser

vices and applications. Thus, isolated environments are needed before launching


novel solutions to the real-world. Creating a testbed for this kind of scenarios


could carry high costs since there are many different devices and communica

tion links involved, so this is not always a viable option. Simulation represents


a solution to evaluate the proposed mechanisms and procedures during an early


stage in their development. However, using simulation brings a new challenge


a practical way, running actual simulations using different scenarios, applica

tions, and placement policies in order to evaluate their performance regarding


resource consumption (i.e., CPU and memory) and execution time.


The rest of the paper is organized as follows. Section 2 introduces a review


of surveys on Cloud/Fog simulators. Section 3 presents the set of six Cloud/Fog


simulators studied, including an individual description of their features. Then a


comparative analysis is performed from two perspectives, conceptual and prac

3


tical. Section 4 offers a functional comparison of the simulators from Section 3.


A more practical evaluation on a subset of the Cloud/Fog simulators is also


presented. Section 5 shows the environment description as well as some issues


that arose during the implementation phase. Section 6 offers the results from


the experiments on execution time, CPU, and memory consumption. Finally,


Section 7 concludes the paper.


on Cloud, and once again, several tools under analysis could be considered as


deprecated, such as iCanCloud and MDCSim.


Another comparative analysis is presented by Fakhfakh et al. [5]. They study


CloudSim [9] and its extensions, including NetworkCloudSim [14], Federated

CloudSim [23], TeachCloud [22], FTCloudSim [24], WorkflowSim [25], Elastic

Sim [26], CloudAnalyst [10], and CloudSimSDN [27]. They also analyze other


4


simulators like GreenCloud [11], CloudSched [28], MDCSim [12], iCanCloud [13],


secCloudSim [29], and GroudSim [16]. The authors present a comparative ta

ble summarizing some characteristics such as platform, availability, energy and


cost model, as well as programming language. The tools analyzed are only fo

cused on Cloud and seem to be no longer supported by the community (i.e.,


iCanCloud, MDCSim, WorkflowSim, CloudAnalyst).


Byrne et al. [6] study thirty three tools to emulate/simulate Cloud environ

but for more general purposes CloudSim is recommended based on its features


and popularity. Svorobej et al. [7] offer an overview of Cloud/Fog simulators


including iFogSim [31], FogNetSim++ [32], FogTorch _π_ [33], EdgeCloudSim [34],


IOTSim [35], EmuFog [36], and Fogbed [37]. The simulators are evaluated in a


conceptual base according to their modeling of resources, applications, infras

tructure, mobility, and scalability.


Qayyum et al. [32] compare their tool, FogNetSim++, with other Cloud/Fog


5


simulators, such as EdgeCloudSim [34], MobIoTSim [38], SimpleIoTSimula

tor [39], IBM BLueMax [40], Google IoT Sim [41], iFogSim [31]/MyiFogSim [42],


Cooja [43], FogTorch [44], RECAP simulator [45], EmuFog [36], Edge-Fog cloud [46],


and MobileFog [47]. They make a conceptual comparison based on factors like


language, platform, support of mobile nodes and scheduling algorithms, and


the presence of an energy module. The discussion is narrowed down to a ta

ble where the characteristics are listed and limited to a conceptual appraisal.


erating on a more global scale. Some of the factors used in the evaluation are


scalability, main features, and environments. The authors proposed a set of


tentative scenarios (e.g., workload planning, workflow modeling, resource allo

cation, service brokering) and recommended some simulators for each one. Ac

cording to their findings, CloudSim [9] and GreenCloud [11] resulted in the most


_general purpose_ simulators, being recommended for most scenarios. From this


study, many of the simulators studied (e.g., CloudAnalyst [10], MDCSim [12],


6


TeachCloud [22], BigHouse [50]) can be considered as deprecated, since their


latest update was over five years ago; others simulators from this study (e.g.,


GreenCloud [11], GroudSim [16]) showed problems when accessing the source


code (i.e., broken links).


Alshammari et al. [51] compare GreenCloud [11] and Mininet [52] with a set


of experiments tailored to appraise the accuracy of each tool in their particu

lar areas (energy consumption and network, respectively). They come up with


the conclusion that GreenCloud [11] was not able to accurately predict the en

ergy consumption for a micro-datacenter, while Mininet [52] showed reasonable


accuracy in modeling network performance.


Table 1 summarizes the evaluated surveys, indicating if the study is centered


in Cloud environments or in the Cloud/Fog continuum; the focus of the paper


(practical or conceptual appraisal); and some other issues found with the work.

|Work|Environment|Focus|Other issues|
|---|---|---|---|
|Ahmed and Sabyasachi [8]|Cloud|Conceptual|Deprecated tools|
|Sakellari and Loukas [21]|Cloud|Conceptual|Deprecated tools|
|Fakhfakh et al. [5]|Cloud|Conceptual|Only CloudSim forks|
|Byrne et al. [6]|Cloud/Fog|Conceptual|A superﬁcial analysis of the simulators|
|Suryateja [30]|Cloud|Conceptual|Unbalanced review/discussion of<br>the simulators selected|
|Svorobej et al. [7]|Cloud/Fog|Conceptual|Lacks of a practical assessment|
|Qayyum et al. [32]|Cloud/Fog|Conceptual|Limited to a conceptual appraisal|
|Tian et al. [48]|Cloud|Conceptual/Practical|The assessment just considered the top tier<br>of the Cloud to Fog continuum|
|Sharkh et al. [49]|Cloud|Conceptual/Practical|Deprecated tools|
|Alshammari et al. [51]|Cloud|Conceptual/Practical|Deprecated tools|



From all the reviewed work, it is noticeable that many of the analyzed simu

lation tools are deprecated or show some inconvenient accessing the source code


or executable file. Moreover, these works are mainly focused on the evalua

tion of Cloud simulation tools, with the exception of Byrne et al. [6], Svorobej


et al. [7], and Qayyum et al. [32]. Although these three study the Cloud/Fog


continuum, they are limited to a conceptual appraisal. There is not a study


7


available (as far as authors know) that compares Cloud/Fog continuum simula

tion tools including a conceptual and practical assessment. This work presents


a set of Cloud/Fog continuum simulation tools or Cloud simulation tools where


the concept of Fog can be included in the experiments, combining a conceptual


and practical evaluation. For this paper, the terms Fog and Edge will be used


interchangeably.


their authors in the respective papers, but also from experience working with


them. The description of each simulator includes the following features: gen

eral purpose, reported metrics, programming language used, license, supported


topologies, application data model, mobility support, architecture, cost and


energy models, federation and resource scalability support, type of simulation


used, and research areas where it has been used.


8


_3.1. iFogSim_


iFogSim [31] is a toolkit that allows modeling IoT applications in Cloud/Fog


environments. It allows the evaluation of the impact of resource manage

ment techniques on network congestion, energy consumption, latency, and cost.


iFogSim is based on Java and is open-source [53]. iFogSim is an extension of


the very well-known Cloud simulator, CloudSim [9].


Physical topologies can be defined using a GUI provided for this purpose


track of resource usage, power consumption, and availability of devices (i.e.,


sensors, actuators, and Fog devices); (ii) resource management, to guarantee


that Quality of Service (QoS) requirements are met, placement and scheduler


components identify the best candidates for hosting an application module and


allocate the resources for said module; and (iii) power monitoring, to monitor


the energy consumption during the simulation. Power consumption receives a


special treatment given that in Fog and IoT-based environments, this becomes


9


impact on energy consumption [54][55] and on latency [56][57][58], and also for


evaluating architectures for Fog environments [59][60][61].


The DDF application model allows to recreate realistic composed appli

cations. Nevertheless, by only offering tree-based topology support, it is not


possible to model other types of topologies.


10


_3.2. CloudSimSDN_


CloudSimSDN [27] is a simulation framework for Software Defined Network

ing (SDN)-enabled Cloud environments. As with iFogSim, CloudSimSDN is


built on top of the CloudSim toolkit; some additional components had to be


added in order to support SDN controller behavior. The simulator also in

cludes the notion of the Edge, by allowing the simulation of Edge switches. The


framework allows the evaluation of resource management policies applicable


The architecture rests over the CloudSim DES core and has some layers on


top to manage Cloud resources (i.e., datacenter, host switch, and link defini

tions), resource allocation and provisioning, the VM services, virtual topology,


and workloads. On top of all this, there are layers to support user code and


scenario description. The architecture is depicted in Figure 2.


As with iFogSim, the cost and energy models are adapted from CloudSim.


There is also support for VMs elasticity and migration, besides the possibil

11


ies, but it is not as fairly suited for works based on applications. In CloudSimSDN,


applications are modeled via a set of tasks (i.e., compute processing and network


transmission) that will be processed in a VM. Considering that measuring power


consumption in switches is a key requirement of the simulator, it is necessary


to have long packet transmission between VMs. CloudSimSDN assumes that


VMs use their network bandwidth entirely during their lifetime, thus just one


12


long packet transmission workload for each VM is given in the workload file.


The aforementioned assumption impacts the granularity level of the application,


restricting the communication process between the modules.


_3.3. YAFS_


Yet Another Fog Simulator (YAFS) [68] is a DES for Cloud/Fog networks.


The main focus of YAFS is the performance evaluation of placement, scheduling,


the execution, thus it is possible to evaluate more complex policies able to han

dle these issues. Additionally, YAFS supports a set of graphics libraries that


allow the visualization of the simulations performed.


There is the possibility to define nodes’ attributes that will enable the char

acterization of cost and energy models. There is also support for scalability


by means of clustering definition of Cloud and Fog nodes. YAFS uses a sim

13


|Applications|Col2|
|---|---|
|Selection<br>**Resource Management**<br>Placement<br>Population|**Utility**<br>**Packages**|
|**Topology Control**|**Topology Control**|
|**Simulation Core (DES Events)**|**Statistical**<br>**Results**|
|**Raw Results**|**Raw Results**|
|**Graphic Results**|**Graphic Results**|


_3.4. EmuFog_


EmuFog [36] is an emulation framework for Fog environments that allows the


simulation of Docker-based applications. EmuFog builds up from MaxiNet [72],


which in turn is based on Mininet [52]. Respecting reported metrics, based on


the fact that EmuFog uses MaxiNet, it is possible to keep track of events in each


local node as a log regarding CPU and memory consumption; however, there is


14


not a generic interface to deal with more global metrics, such as response time.


The programming language used is Java. EmuFog is available under the MIT


license, and it is open-source and free to download [73].


It is possible to use conventional topology generators such as BRITE [74]


or also importing real-world datasets like from CAIDA [75]. The topology can


also be customized to fulfill users’ needs. Users can define the placement of Fog


computing nodes on top of the specified topology according to different place
















Figure 4: EmuFog architecture (Adapted from [36])


The workflow begins with the topology generation (either external or cus

tomized) to a topology enhancement by applying a placement strategy taking


into consideration the Fog nodes’ characteristics and the Edge occupancy. This,


15


together with the Docker-based application model, is fed to the MaxiNet en

gine for emulation. It is possible to use and tune cost models, but there is no


energy model available. Regarding federation and elasticity, Emufog supports


adaptive functions from the topology infrastructure; however, it does not define


any mechanism to deal with computational nodes elasticity.


EmuFog does not follow any type of simulation, since it is an emulation tool.


Consequently, EmuFog allows deploying real applications under a controllable


The Fog infrastructure consists of IoT devices, Fog nodes and Cloud data

centers, and the communication links that connect them. The model is abstract


enough to allow the definition of arbitrary topologies. Applications are defined


as a triplet composed by the software modules, the interactions between them,


and users’ requests. FogTorch _π_ does not support mobility in its simulations.


Figure 5 shows the structure of the FogTorch _π_ architecture and operation.


16


FogTorch _π_ uses latency and bandwidth (differentiating between upload and


download per link) as QoS attributes. The Monte Carlo method is used to


account for probabilities when assigning QoS profiles to communication links.


For each run, a particular Fog infrastructure is provided as input, choosing a


QoS profile for each communication link. Finally, the output is a set of eligible


deployments.



















process. Concerning scalability, FogTorch _π_ assumes that Cloud and Fog nodes


have unbounded hardware capabilities which denote that real scalability and


elasticity support is not contemplated in the simulator.


FogTorch _π_ uses DES and a Monte Carlo approach for simulation. This tool


has previously been used in works related to offloading in Cloud/Fog environ

ments [79][80].


17


For simple deployment evaluation, FogTorch _π_ could be a good option since


it is focused on this task. Nevertheless, FogTorch _π_ is referred to by its authors


as a prototype tool [44], thus it might not have enough maturity.


_3.6. EdgeCloudSim_


EdgeCloudSim is another fork from CloudSim [9] mainly focused on Edge


computing [34]. This tool covers different aspects of modeling, including net

bile devices use applications, and the Edge and Cloud servers provide the corre

sponding services. A load generator is used to characterize the tasks generated


by the applications executed. For configuration, three files are needed [82]: (i)


simulation parameters in the form of key-value pairs (e.g., simulation time, mo

bile devices used), (ii) an Extensible Markup Language (XML) file containing


the description of the applications and their characteristics (e.g., task length,


18


input/output data size), and (iii) the Edge server topology and access point


associated.























cies [84] and proposed Edge architectures [85][86], as well as fault-tolerance


mechanisms [87].


EdgeCloudSim provides the possibility to define mobility, network link, and


edge server models to measure different aspects of Cloud/Fog environments,


making it suitable to evaluate the behavior of IoT and Edge applications/services.


However, the simulator uses a single server queue model to calculate the net

19


work delay, restricting the behaviour of network access technologies to a simple


model which impacts its accuracy.


**4. Functional Comparison of Cloud/Fog Simulators**


After the brief review of the simulation tools, this section presents a concep

tual analysis of their features, based on the information obtained from the pa

pers presenting them, the experience working with some of them (i.e., iFogSim,

|Simulators<br>Characteristics|iFogSim|CloudSimSDN|YAFS|EmuFog|FogTorchπ|EdgeCloudsim|
|---|---|---|---|---|---|---|
|**Latest Release**|2017|2018|2019|2018|2017|2018|
|**First Release**|2016|2015|2018|2017|2016|2017|
|**Date of publication**|2017|2015|2019|2017|2017|2017|
|**Community support**|Low|Moderate|Moderate|Low|Low|Moderate|
|**Citations**|334|65|34|20|29|56|



From Table 2, it is noticeable that CloudSimSDN, YAFS, EmuFog, and


EdgeCloudSim are the most recently updated projects, while FogTorch _π_ and


20


iFogSim are not so far behind (two years since the latest update). The most ma

ture tools (according to the Release Date and Date of Publication) are iFogSim,


CloudSimSDN, and FogTorch _π_ ; with YAFS being the most recent. This is also


reflected in the _Citation_ category, where EmuFog and YAFS have significantly


fewer citations; this could be highly influenced by the lack of maturity of the


tools and their recent creation.


Regarding the Community support, there is no official discussion group


to think it is not too popular among researchers.


The next evaluation is focused on the technical features. In Table 3, the row


_Language_ means the programming language used to code the experiments; the


_Topologies_ category refers to the types of network topologies that are supported


by the tool; the presence of the feature _Fault Injection_ indicates if the tool is


able to simulate random failures in the topology or if dynamic topologies are


supported; _Application Model_ refers to the representation of an application in


21


the context of the tool; _Mobility_ indicates whether the simulator has support for


this feature; the category _Cost and Energy Model_ indicates if there is already a


model (for cost and/or energy) implemented or the possibility for it to be added


by the user via built-in features; and the row named _Federation and Scalability_


shows if there is support to define federations and scale upwards or downwards


the resources used by the VMs or building clusters (i.e., grouping or ungrouping


computational nodes) in the Cloud/Fog environment. Since all evaluated tools


include support for Fog environments, and all use DES (except EmuFog, which


uses emulation), these two features will not be included in the table.


Table 3: Technical Comparison of Cloud/Fog simulators regarding their characteristics

|Simulators<br>Characteristics|iFogSim|CloudSimSDN|YAFS|EmuFog|FogTorchπ|EdgeCloudSim|
|---|---|---|---|---|---|---|
|**Language**|Java|Java|Python|Java|Java|Java|
|**Topologies**|Tree|Arbitrary|Arbitrary|Arbitrary|Arbitrary|Arbitrary|
|**Fault Injection**|No|No|Yes|Yes|No|No|
|**Application Model**|Modular|Service-chain|Modular|Docker-based|Modular|Modular|
|**Mobility**|No|No|Yes|No|No|Yes|
|**Cost and Energy Model**|Yes|Yes|Yes|Partial|Yes|Partial|
|**Federation and Scalability**|Yes|Yes|Yes|Partial|No|Partial|



From Table 3 it is noteworthy that the most used programming language is


Java, but newer tools (i.e., YAFS) use Python. About the topologies, the most


useful is to have support for an arbitrary design, which will enable to recre

ate different simulation scenarios; iFogSim has a disadvantage by only allowing


tree topologies. With iFogSim, the communication is only possible within the


same branch of the tree, thus if a user wants to try, for instance, a customized


placement policy, it would not be possible with iFogSim, since by placing ap

plication modules in different branches, the communication will not be carried


out correctly (i.e., will not be included in the simulation’s results).


Other essential features are the support for fault injection as well as adding


or removing nodes and links arbitrarily. These features will allow to portrait


more complex experiments and to test out a wider variety of mechanisms to


handle resilience and fault tolerance in more realistic environments. From the


selected tools, only YAFS and EmuFog offer fault injection support.


22


Regarding application modeling, different approaches are taken. A common


way that is close to real environments is using a modular approach where the


application is defined as a set of modules (or microservices) that constitute the


whole. This method is used by iFogSim, YAFS, FogTorch _π_, and EdgeCloudSim.


On the other hand, CloudSimSDN uses a service-chain model for applications.


CloudSimSDN is more oriented to infrastructure while the other tools are ori

ented to applications. Finally, EmuFog allows using real-life Docker-based ap

Edge devices, as well as the Cloud datacenters, as a needed feature for the


simulator.


Fog environments are dynamic by nature. This feature requires adaptive


functions to enable asking for more resources or release them on-demand, as


well as to deal with variations on the service infrastructure (e.g., data bursts,


communication failures). Simulators as iFogSim, CloudSimSDN, and YAFS sup

port the dynamism and on-demand requirements of Fog services/applications


23


via VM elasticity and migration, federation polices, and clustering of compu

tational nodes. Emufog has scalability support regarding the communication


and topology infrastructure; nevertheless, lacks on strategies to deal with on

demand requirements of services/applications inside computational nodes. Fi

nally, EdgeCloudSim only supports Federation and Scalability between nodes


of the same tier (only Cloud or only Fog), which means that it is not possible


to achieve a proper orchestration along the Cloud to Fog continuum.


lists the metrics reported by each simulator. The presence of a checkmark (✓)


indicates that the simulator reports that metric, while a dash (–) says otherwise.


It is noticeable that iFogSim, CloudSimSDN, and YAFS offer a more detailed


report of the simulation, while EmuFog has the poorest. The metrics that


are more often reported are those related to resource consumption (i.e., CPU,


memory, bandwidth, and energy), while the metrics with the least support are


those related with fault tolerance (i.e., failed tasks, waiting time, availability).

|Simulators<br>Metrics|iFogSim|CloudSimSDN|YAFS|EmuFog|FogTorchπ|EdgeCloudsim|
|---|---|---|---|---|---|---|
|**CPU consumption**|✓|✓|✓|✓|✓|✓|
|**Memory consumption**|✓|✓|✓|✓|✓|✓|
|**Bandwidth consumption**|✓|✓|✓|✓|✓|–|
|**Energy consumption**|✓|✓|✓|–|–|–|
|**Deployment cost**|✓|✓|✓|–|✓|–|
|**Latency**|✓|–|✓|–|✓|✓|
|**Execution time**|✓|✓|–|–|–|–|
|**CPU time**|✓|✓|✓|–|–|–|
|**Network time**|✓|✓|✓|–|–|–|
|**Failed tasks**|✓|✓|–|–|–|✓|
|**Waiting time**|–|–|✓|–|–|–|
|**Link availability**|–|✓|–|–|–|–|
|**Node availability**|–|–|✓|–|–|–|



With these findings in mind, it was time to move forward to a more practical


assessment of the tools. This preliminary analysis allowed to select the tools


from this set that will be evaluated in a practical way, that is, prepare some basic


24


experiments and measure the resource consumption of each tool to determine


their performance under different scenarios. Both technical and non-technical


features are considered in this process.


The first and foremost feature used for the selection was the support of the


Fog concept and services/applications requirements in the experiments. Mainly,


the following key features were considered [3]: (i) location awareness and low

latency, to achieve latency requirements it is crucial to have a notion regarding


FogTorch _π_ was discarded because of its low popularity (low number of ci

tations while being available for a long time), and also because it is consid

ered as a prototype tool by its authors [33]. EdgeCloudSim lacks some critical


requirements in the Cloud to Fog continuum, such as, execution of tasks on


Edge devices and task migration between Cloud and Fog tiers; additionally,


EdgeCloudSim has limited support of application performance metrics which


25


restricts the amount of information that can be gathered from experiments per

formed with this tool to resource consumption (e.g., CPU, memory), latency,


and failed tasks. This issue drastically narrows its scope for experimental work.


EmuFog was discarded since it is an emulation tool and not for simulation, and


also for its even more limited metrics support.


The practical evaluation is focused on the performance of each tool, namely


resource consumption and execution time, thus giving researchers a glance at


_5.1. Simulation environment description_


To characterize the experiments conducted, as well as being able to recreate


them, a hardware description is provided. Then, a depiction of the applications


modeled is provided, and finally the infrastructure topology is explained.


The experiments were carried out on a PC with 8 GB 1333MHz DDR3


RAM and 3 _._ 40GHz Intel Core i7-3770HQ with 4 cores and 8 threads (2 threads


26


per core) processor. The PC was running Ubuntu 18 _._ 04 _._ 2 LTS (Kernel 4 _._ 15 _._ 0 _−_


52 _−_ generic) operating system. Regarding the programming languages, the Java


version used for iFogSim and CloudSimSDN was 12 _._ 0 _._ 1, while Python 2 _._ 7 _._ 15 was


used for YAFS.


_5.1.1. Applications modeled_


For the actual experiments, three different types of applications were defined.


The first application is a simple eHealth application, in Figure 7, with a sensor













camera via the PTZ (Pan-Tilt-Zoom) control module. It is also possible to send


the video data to the object detector module which in turn can send the object


location to the object tracker module to determine the PTZ command to follow


the tracked object (using 10 ms intervals). Finally, it is also possible to send


the video data about the detected object to the user interface.


Finally, the third application emulates a latency sensitive game (VRGame),


shown in Figure 9 (the EEG Tractor Beam Game as described by Gupta et


27


tions to find in Cloud/Fog scenarios, which will regularly be used in simulations


to evaluate Cloud/Fog related mechanisms, thus making them good examples


to assess the simulation tools.


_5.1.2. Infrastructure topology_


The applications described in Subsection 5.1.1 were deployed in the topol

ogy shown in Figure 10, with (from top to bottom) a Cloud layer with a cen

28


|Layer<br>Resources|Cloud|Fog|IoT|
|---|---|---|---|
|**CPU**|44800 MIPS|2800 MIPS|1000 MIPS|
|**Memory**|40 GB|4 GB|1 GB|
|**Bandwidth**|10 GB|1 GB|100 MB|


The decision of using this topology instead of a more diverse/complex one


relies in the inherent limitation of iFogSim that only supports communication


among the nodes belonging to the same branch within the tree, as described in


29


policies were used Cloud and Edge, where the first one favors the deployment


of the application modules in the Cloud datacenter, while the second one tries


to use the Fog micro-datacenters and only deploys the application modules


on the Cloud when the micro-datacenters run-out of resources. Accordingly,


each application was evaluated in all the possible scenarios previously described,


giving a total of 30 scenarios (i.e., 15 nodes’ configuration times 2 placement


30


policies).


For both YAFS and iFogSim, the applications were implemented as a set


of modules following the flow diagrams shown in Figures 7 to 9, following the


DDF model approach offered by the simulators. For CloudSimSDN, the modules


were mapped to a set of services in a service-chain that was later deployed in the


infrastructure according to the simulation model supported by this simulator.


Furthermore, since CloudSimSDN does not implement the concepts of sensors


units, which was insufficient for some of the experiments that were performed.


So, it was decided to change the timeout to 550 time units to guarantee the


proper completion of all the experiments and a fair comparison of the tools.


Furthermore, a waiting condition arose during the execution of some of the


scenarios of the application VRGame with the iFogSim simulator, resulting in


process starvation. This starvation issue was obtained in the following scenarios:


31


8 _x_ 12, 12 _x_ 8, 16 _x_ 8, 16 _x_ 12, 20 _x_ 4, 20 _x_ 8, and 20 _x_ 12; _Fogs nodes x Devices_ respec

tively. The experiments were repeated for Ubuntu 18 _._ 04 _._ 2 LTS and Windows 10


Pro Version 1809 using Java versions 10 _._ 0.a and 12 _._ 0 _._ 1 to verify their behavior,


getting the same results. In order to figure out the cause of the starvation,


the tool Java Mission Control [93] was used to track the progress and behavior


of the Java threads. It was noticeable that the starvation was caused by the


thread _Finalizer_ as depicted in Figure 11. A further analysis of the behavior of


consumption, namely memory, CPU, and execution time, in order to measure


the performance of each simulator. The tool _psrecord_ [94] was used to record


the CPU and memory activity of the simulators’ process. Timestamps were


grabbed in the beginning and end of each experiment to measure the time.


The experiments were repeated 30 times to minimize the statistical error. Also,


after each run, a cleanup of the environment (remove Java and Python leftover


32


processes from the operating system) was done to guarantee the equality of


conditions between each run. The results obtained from the experiments are


presented in the following section.


**6. Experimental assessment of Cloud/Fog simulators**


A performance analysis regarding execution time, CPU, and memory con

sumption of the simulation of three Cloud/Fog applications (i.e., eHealth, Surveil

_•_ In the box plots, _A_ ~~_B_~~ represents: _A_ the policy used ( _C_ for Cloud and _E_


for Edge), and _B_ the number of Fog nodes;


_•_ The Y-axis is normalized for all the subplots unless it is explicitly said


otherwise.


33


In the case of iFogSim, as was explained in Subsection 5.2, the simulation


for the VRGame application could not be completed in all the scenarios, given


some waiting issues (i.e., process starvation) that presented themselves during


the experiments, thus it was decided to exclude the plots related with this


application for this simulator. Moreover, in the case of YAFS, some results are


very far on the scale from one another, generating some visualization problems


when they are placed in the same plot. Since the trend visible on the plots was


increased significantly with the complexity of the scenario, especially for the


Cloud policy. Since the eHealth application has only one module outside the


user’s device, with the Cloud policy, this module is sent to the Cloud, generating


more traffic and network congestion.


Figure 14 depicts the execution time results for YAFS. In this case, the


Y-axis is normalized per placement policy (i.e., Cloud and Edge). For the


34


|0.0|eHealth<br>Surveillance|Col3|
|---|---|---|
|2.5<br>5.0<br>7.5|2.5<br>5.0<br>7.5|2.5<br>5.0<br>7.5|
|0.0<br>|0.0<br>|0.0<br>|
|5.0<br>7.5|5.0<br>7.5|5.0<br>7.5|
|5.0<br>7.5|5.0<br>7.5||
|5.0<br>7.5|5.0<br>7.5|~~x8~~<br>~~12x8~~<br>~~16x8~~<br>~~20x8~~<br>ogs x 8 Devices|


|0.0|Col2|Col3|Col4|Col5|
|---|---|---|---|---|
|2.5<br>5.0<br>7.5|2.5<br>5.0<br>7.5|2.5<br>5.0<br>7.5|2.5<br>5.0<br>7.5|2.5<br>5.0<br>7.5|
|2.5<br>5.0<br>7.5|2.5<br>5.0<br>7.5|2.5<br>5.0<br>7.5|||
|0.0<br>|0.0<br>|0.0<br>|0.0<br>|0.0<br>|
|5.0<br>7.5|5.0<br>7.5|5.0<br>7.5|5.0<br>7.5|5.0<br>7.5|
|5.0<br>7.5|5.0<br>7.5|~~x12~~<br>~~12x12 16x12 20x12~~<br>gs x 12 Devices|~~x12~~<br>~~12x12 16x12 20x12~~<br>gs x 12 Devices|~~12~~<br>|
















|0.0|Col2|Col3|Col4|Col5|
|---|---|---|---|---|
|2.5<br>5.0<br>7.5|2.5<br>5.0<br>7.5|2.5<br>5.0<br>7.5|2.5<br>5.0<br>7.5|2.5<br>5.0<br>7.5|
|2.5<br>5.0<br>7.5|2.5<br>5.0<br>7.5|2.5<br>5.0<br>7.5|||
|7.5<br>0.0<br>|7.5<br>0.0<br>|7.5<br>0.0<br>|7.5<br>0.0<br>|7.5<br>0.0<br>|
|5.0<br>|5.0<br>|5.0<br>|5.0<br>|5.0<br>|
|5.0<br>|5.0<br>|~~x12~~<br>~~12x12 16x12 20x12~~<br>gs x 12 Devices|~~x12~~<br>~~12x12 16x12 20x12~~<br>gs x 12 Devices|~~12~~<br>|



_6.2. CPU Consumption_


The results regarding CPU consumption are discussed next. Figure 15 illus

trates the results for iFogSim; similar results were obtained for CloudSimSDN.


It is possible to see how the values decrease as the scenario gets more com

plex, which might seem contradictory. A multi-thread execution environment


35


|Col1|Col2|
|---|---|
||~~12~~|
























|0|Col2|
|---|---|
|~~4x8~~<br>~~8x8~~<br>~~12x8~~<br>~~16x8~~<br>~~20x8~~<br>(b) Fogs x 8 Devices<br>0<br>2<br>4<br>6<br>8<br><br>eHealth<br>Surveillance<br>VRGame<br>~~4x8~~<br>~~8x8~~<br>~~12x8~~<br>~~16x8~~<br>~~20x8~~<br>(e) Fogs x 8 Devices<br>0<br>2<br>4<br>6<br>8<br>0<br>eHealth<br>Surveillance<br>VRGame|~~4x8~~<br>~~8x8~~<br>~~12x8~~<br>~~16x8~~<br>~~20x8~~<br>(b) Fogs x 8 Devices<br>0<br>2<br>4<br>6<br>8<br><br>eHealth<br>Surveillance<br>VRGame<br>~~4x8~~<br>~~8x8~~<br>~~12x8~~<br>~~16x8~~<br>~~20x8~~<br>(e) Fogs x 8 Devices<br>0<br>2<br>4<br>6<br>8<br>0<br>eHealth<br>Surveillance<br>VRGame|
|~~4x8~~<br>~~8x8~~<br>~~12x8~~<br>~~16x8~~<br>~~20x8~~<br>(b) Fogs x 8 Devices<br>0<br>2<br>4<br>6<br>8<br><br>eHealth<br>Surveillance<br>VRGame<br>~~4x8~~<br>~~8x8~~<br>~~12x8~~<br>~~16x8~~<br>~~20x8~~<br>(e) Fogs x 8 Devices<br>0<br>2<br>4<br>6<br>8<br>0<br>eHealth<br>Surveillance<br>VRGame||
|~~4x8~~<br>~~8x8~~<br>~~12x8~~<br>~~16x8~~<br>~~20x8~~<br>(b) Fogs x 8 Devices<br>0<br>2<br>4<br>6<br>8<br><br>eHealth<br>Surveillance<br>VRGame<br>~~4x8~~<br>~~8x8~~<br>~~12x8~~<br>~~16x8~~<br>~~20x8~~<br>(e) Fogs x 8 Devices<br>0<br>2<br>4<br>6<br>8<br>0<br>eHealth<br>Surveillance<br>VRGame|~~x8~~<br>~~12x8~~<br>~~16x8~~<br>~~20x8~~<br>ogs x 8 Devices|


|0|Col2|Col3|Col4|
|---|---|---|---|
|~~4x12~~<br>~~8x12~~<br>~~12x12~~<br>~~16x12~~<br>~~20x12~~<br>(c) Fogs x 12 Devices<br>0<br>2<br>4<br>6<br>8<br><br>~~4x12~~<br>~~8x12~~<br>~~12x12~~<br>~~16x12~~<br>~~20x12~~<br>(f) Fogs x 12 Devices<br>0<br>2<br>4<br>6<br>8<br>0|~~4x12~~<br>~~8x12~~<br>~~12x12~~<br>~~16x12~~<br>~~20x12~~<br>(c) Fogs x 12 Devices<br>0<br>2<br>4<br>6<br>8<br><br>~~4x12~~<br>~~8x12~~<br>~~12x12~~<br>~~16x12~~<br>~~20x12~~<br>(f) Fogs x 12 Devices<br>0<br>2<br>4<br>6<br>8<br>0|~~4x12~~<br>~~8x12~~<br>~~12x12~~<br>~~16x12~~<br>~~20x12~~<br>(c) Fogs x 12 Devices<br>0<br>2<br>4<br>6<br>8<br><br>~~4x12~~<br>~~8x12~~<br>~~12x12~~<br>~~16x12~~<br>~~20x12~~<br>(f) Fogs x 12 Devices<br>0<br>2<br>4<br>6<br>8<br>0|~~4x12~~<br>~~8x12~~<br>~~12x12~~<br>~~16x12~~<br>~~20x12~~<br>(c) Fogs x 12 Devices<br>0<br>2<br>4<br>6<br>8<br><br>~~4x12~~<br>~~8x12~~<br>~~12x12~~<br>~~16x12~~<br>~~20x12~~<br>(f) Fogs x 12 Devices<br>0<br>2<br>4<br>6<br>8<br>0|
|~~4x12~~<br>~~8x12~~<br>~~12x12~~<br>~~16x12~~<br>~~20x12~~<br>(c) Fogs x 12 Devices<br>0<br>2<br>4<br>6<br>8<br><br>~~4x12~~<br>~~8x12~~<br>~~12x12~~<br>~~16x12~~<br>~~20x12~~<br>(f) Fogs x 12 Devices<br>0<br>2<br>4<br>6<br>8<br>0|~~4x12~~<br>~~8x12~~<br>~~12x12~~<br>~~16x12~~<br>~~20x12~~<br>(c) Fogs x 12 Devices<br>0<br>2<br>4<br>6<br>8<br><br>~~4x12~~<br>~~8x12~~<br>~~12x12~~<br>~~16x12~~<br>~~20x12~~<br>(f) Fogs x 12 Devices<br>0<br>2<br>4<br>6<br>8<br>0|||
|~~4x12~~<br>~~8x12~~<br>~~12x12~~<br>~~16x12~~<br>~~20x12~~<br>(c) Fogs x 12 Devices<br>0<br>2<br>4<br>6<br>8<br><br>~~4x12~~<br>~~8x12~~<br>~~12x12~~<br>~~16x12~~<br>~~20x12~~<br>(f) Fogs x 12 Devices<br>0<br>2<br>4<br>6<br>8<br>0||||
|~~4x12~~<br>~~8x12~~<br>~~12x12~~<br>~~16x12~~<br>~~20x12~~<br>(c) Fogs x 12 Devices<br>0<br>2<br>4<br>6<br>8<br><br>~~4x12~~<br>~~8x12~~<br>~~12x12~~<br>~~16x12~~<br>~~20x12~~<br>(f) Fogs x 12 Devices<br>0<br>2<br>4<br>6<br>8<br>0|~~x12~~<br>~~12x12~~<br>~~16x12~~<br>~~20x12~~<br>gs x 12 Devices|~~x12~~<br>~~12x12~~<br>~~16x12~~<br>~~20x12~~<br>gs x 12 Devices|~~12~~|



Figure 13: Applications’ execution time in CloudSimSDN


scheduled by the Java Virtual Machine (JVM) was observed (both iFogSim and


CloudSimSDN use Java) with one thread assigned to the simulation and other


threads associated to internal tasks for the JVM [95], such as reclaiming unused


To verify this fact, Figure 16 shows the histograms of CPU consumption


for iFogSim during the simulation of the Surveillance application for different


scenarios. It is noticeable that the CPU consumption remains around 100% in


more complex scenarios and only exceeds this value at some points where the


JVM’s external tasks are performed, such as, at the beginning of the simulation


when it is necessary to instantiate objects and other data structures. For shorter


simulations (i.e., less complex scenarios), these peaks in processing affect more


the average CPU consumption than for more extended simulation (more com

plex scenarios), generating the unexpected behavior in the CPU consumption.


Although Figure 16 refers to the simulations carried out in iFogSim, a similar


36


|4x12 8x12 12x12 16x12 20x12 (c) Fogs x 12 Devices 0 300|x12 8x12 12x12 16x12 20x12 (c) Fogs x 12 Devices|Col3|Col4|Col5|
|---|---|---|---|---|
|~~4x12~~<br>~~8x12 12x12 16x12 20x12~~<br>(f) Fogs x 12 Devices<br>0<br>50<br>100<br>150<br>200<br>250<br>300|||||
|~~4x12~~<br>~~8x12 12x12 16x12 20x12~~<br>(f) Fogs x 12 Devices<br>0<br>50<br>100<br>150<br>200<br>250<br>300|||||
|~~4x12~~<br>~~8x12 12x12 16x12 20x12~~<br>(f) Fogs x 12 Devices<br>0<br>50<br>100<br>150<br>200<br>250<br>300||~~x12 12x12 16x12 20x12~~<br>gs x 12 Devices|~~x12 12x12 16x12 20x12~~<br>gs x 12 Devices|~~12~~<br>|



Overall, there is some interference in the CPU consumption from the Java


internal processes with iFogSim and CloudSimSDN. YAFS presents a more


predictable behaviour. The most CPU demanding application was the video


Surveillance for YAFS and iFogSim, and the VRGame for CloudSimSDN.


37


|375|Col2|Col3|Col4|Col5|Col6|Col7|Col8|
|---|---|---|---|---|---|---|---|
|275<br>300<br>325<br>350<br>375<br>eHealth)||||||||
|275<br>300<br>325<br>350<br>375<br>eHealth)||||||||
|~~C~~<br>150<br>175<br>200<br>225<br>250<br>CPU % (||||||||
|~~C~~<br>150<br>175<br>200<br>225<br>250<br>CPU % (|~~4~~<br>~~Cx8~~<br>~~Cx~~<br>|~~4~~<br>~~Cx8~~<br>~~Cx~~<br>|~~16 Cx20~~<br>~~E~~<br>|~~16 Cx20~~<br>~~E~~<br>|~~x4~~<br>~~E~~<br>|~~x8~~<br>~~Ex~~<br>|~~16 Ex~~|


|75|Col2|Col3|Col4|Col5|Col6|Col7|
|---|---|---|---|---|---|---|
|75<br>00<br>25<br>50<br>5|||||||
|75<br>00<br>25<br>50<br>5|||||||
|00<br>25<br>50|||||||
|~~C~~<br>50<br>5|~~4~~<br>~~Cx8~~<br>~~Cx~~<br>|~~4~~<br>~~Cx8~~<br>~~Cx~~<br>|~~16 Cx20~~<br>~~E~~<br>|~~16 Cx20~~<br>~~E~~<br>|~~4~~<br>~~Ex8~~<br>|~~Ex16 Ex~~<br>|


|75|Col2|Col3|Col4|Col5|Col6|Col7|Col8|
|---|---|---|---|---|---|---|---|
|75<br>00<br>25<br>50<br>5||||||||
|75<br>00<br>25<br>50<br>5||||||||
|00<br>25<br>50||||||||
|~~C~~<br>50<br>5|~~4~~<br>~~Cx8~~<br>~~Cx~~<br>|~~4~~<br>~~Cx8~~<br>~~Cx~~<br>|~~16 Cx20~~<br>~~E~~<br>|~~16 Cx20~~<br>~~E~~<br>|~~4~~<br>~~E~~<br>|~~x8~~<br>~~Ex~~<br>|~~16 Ex~~|


|375|Col2|Col3|Col4|Col5|Col6|Col7|Col8|
|---|---|---|---|---|---|---|---|
|250<br>275<br>300<br>325<br>350<br>375<br>% (Surveillance)||||||||
|250<br>275<br>300<br>325<br>350<br>375<br>% (Surveillance)||||||||
|250<br>275<br>300<br>325<br>350<br>375<br>% (Surveillance)||||||||
|~~C~~<br>150<br>175<br>200<br>225<br>CPU|~~4~~<br>~~Cx8~~<br>~~Cx~~<br>|~~4~~<br>~~Cx8~~<br>~~Cx~~<br>|~~16 Cx20~~<br>~~E~~<br>|~~16 Cx20~~<br>~~E~~<br>|~~x4~~<br>~~E~~<br>|~~x8~~<br>~~Ex~~<br>|~~16 Ex~~|


|75|Col2|Col3|Col4|Col5|Col6|Col7|
|---|---|---|---|---|---|---|
|5<br>50<br>5|||||||
|5<br>50<br>5|||||||
|50<br>75<br>00<br>|||||||
|~~C~~<br>50<br>75<br>00<br>25|~~4~~<br>~~Cx8~~<br>~~Cx~~<br>|~~4~~<br>~~Cx8~~<br>~~Cx~~<br>|~~16 Cx20~~<br>~~E~~<br>|~~16 Cx20~~<br>~~E~~<br>|~~4~~<br>~~Ex8~~<br>|~~Ex16 Ex~~<br>|


|75|Col2|Col3|Col4|Col5|Col6|Col7|Col8|
|---|---|---|---|---|---|---|---|
|5<br>50<br>5||||||||
|5<br>50<br>5||||||||
|50<br>75<br>00<br>||||||||
|~~C~~<br>50<br>75<br>00<br>25|~~4~~<br>~~Cx8~~<br>~~Cx~~<br>|~~4~~<br>~~Cx8~~<br>~~Cx~~<br>|~~16 Cx20~~<br>~~E~~<br>|~~16 Cx20~~<br>~~E~~<br>|~~4~~<br>~~E~~<br>|~~x8~~<br>~~Ex~~<br>|~~16 Ex~~|



over, the variance in the values obtained is high for iFogSim and CloudSimSDN;


meanwhile, for YAFS the memory consumption was quite stable during the sim

ulations. Notice that the Y-axis is not normalized on this case, to get a better


visualization since the results were so far apart from one another.


For CloudSimSDN, the results oscillate between 90 and 200 for all the sce

narios. The consumption for the Cloud policy was more prominent than for the


Edge policy in the case of the eHealth application while remaining equitable


38


As expected, the memory consumption rises as the modelled application


and scenario get more complex. iFogSim was the simulator with the highest


memory consumption in average, while CloudSimSDN and YAFS had fairly


similar results. Additionally, the values for memory consumption with YAFS


show a very low variance.


A more detailed discussion of the results obtained is presented in the follow

39


|100.0 e)|Col2|Col3|Col4|Col5|Col6|Col7|Col8|
|---|---|---|---|---|---|---|---|
|~~C~~<br>97.5<br>98.0<br>98.5<br>99.0<br>99.5<br>CPU % (Surveillanc||||||||
|~~C~~<br>97.5<br>98.0<br>98.5<br>99.0<br>99.5<br>CPU % (Surveillanc|~~4~~<br>~~Cx8~~<br>~~Cx~~<br>|~~4~~<br>~~Cx8~~<br>~~Cx~~<br>|~~16 Cx20~~<br>~~E~~<br>|~~16 Cx20~~<br>~~E~~<br>|~~x4~~<br>~~E~~<br>|~~x8~~<br>~~Ex~~<br>|~~16 Ex~~|


|100.0|Col2|Col3|Col4|Col5|Col6|Col7|
|---|---|---|---|---|---|---|
|99.0<br>99.2<br>99.4<br>99.6<br>99.8|||||||
|99.0<br>99.2<br>99.4<br>99.6<br>99.8|~~x4~~<br>~~Cx8~~<br><br>|~~x16 Cx20~~<br>~~E~~<br>|~~x16 Cx20~~<br>~~E~~<br>|~~4~~<br>~~Ex8~~<br>|~~Ex16 E~~<br>|~~x20~~|


|99.9 100.0|Col2|Col3|Col4|Col5|Col6|Col7|Col8|Col9|
|---|---|---|---|---|---|---|---|---|
|99.3<br>99.4<br>99.5<br>99.6<br>99.7<br>99.8<br>99.9|||||||||
|99.3<br>99.4<br>99.5<br>99.6<br>99.7<br>99.8<br>99.9|~~Cx4~~<br>~~Cx8~~<br>~~Cx~~<br>|~~Cx4~~<br>~~Cx8~~<br>~~Cx~~<br>|~~16 Cx20~~<br>~~E~~<br>|~~16 Cx20~~<br>~~E~~<br>|~~4~~<br>~~E~~<br>|~~x8~~<br>~~E~~<br>|~~16 E~~|~~x20~~|


|99.5 e)|Col2|Col3|Col4|Col5|Col6|Col7|Col8|
|---|---|---|---|---|---|---|---|
|~~C~~<br>97.5<br>98.0<br>98.5<br>99.0<br><br>CPU % (VRGam||||||||
|~~C~~<br>97.5<br>98.0<br>98.5<br>99.0<br><br>CPU % (VRGam|~~4~~<br>~~Cx8~~<br>~~Cx~~<br>|~~4~~<br>~~Cx8~~<br>~~Cx~~<br>|~~16 Cx20~~<br>~~E~~<br>|~~16 Cx20~~<br>~~E~~<br>|~~x4~~<br>~~E~~<br>|~~x8~~<br>~~Ex~~<br>|~~16 Ex~~|


|99.8|Col2|Col3|Col4|Col5|Col6|Col7|
|---|---|---|---|---|---|---|
|99.0<br>99.2<br>99.4<br>99.6<br>|||||||
|99.0<br>99.2<br>99.4<br>99.6<br>|~~x4~~<br>~~Cx8~~<br><br>|~~Cx16 Cx20~~<br>~~E~~<br>|~~Cx16 Cx20~~<br>~~E~~<br>|~~4~~<br>~~Ex8~~<br>|~~Ex16 E~~<br>|~~x20~~|


|99.9|Col2|Col3|Col4|Col5|Col6|Col7|Col8|Col9|
|---|---|---|---|---|---|---|---|---|
|99.4<br>99.5<br>99.6<br>99.7<br>99.8|||||||||
|99.4<br>99.5<br>99.6<br>99.7<br>99.8|~~Cx4~~<br>~~Cx8~~<br>~~Cx~~<br>|~~Cx4~~<br>~~Cx8~~<br>~~Cx~~<br>|~~16 Cx20~~<br>~~E~~<br>|~~16 Cx20~~<br>~~E~~<br>|~~x4~~<br>~~E~~<br>|~~x8~~<br>~~E~~<br>|~~16 E~~|~~x20~~|



regarding their usability and versatility.


Before moving forward with the grouped discussion, a special mention re

garding some practical issues should be pointed out, and it is the starvation


condition reached using iFogSim during some scenarios of the VRGame ap

plication. As discussed in Subsection 5.2, it was impossible to complete the


simulations for some scenarios, this means that the current version of iFogSim


40


|500<br>450<br>400<br>350<br>300<br>250|Col2|Col3|Col4|Col5|Col6|Col7|Col8|
|---|---|---|---|---|---|---|---|
|250<br>300<br>350<br>400<br>450<br>500<br>||||||||
|250<br>300<br>350<br>400<br>450<br>500<br>||||||||


|800<br>700<br>600<br>500<br>400<br>300|Col2|Col3|Col4|Col5|Col6|Col7|
|---|---|---|---|---|---|---|
|300<br>400<br>500<br>600<br>700<br>800|||||||
|300<br>400<br>500<br>600<br>700<br>800|||||||


|000|Col2|Col3|Col4|Col5|Col6|Col7|Col8|
|---|---|---|---|---|---|---|---|
|400<br>500<br>600<br>700<br>800<br>900<br>000||||||||
|400<br>500<br>600<br>700<br>800<br>900<br>000||||||||
|400<br>500<br>600<br>700<br>800<br>900<br>000||||||||

















policy placement mechanism generates a saturation in the network infrastruc

ture that affects the runtime in iFogSim and CloudSimSDN; on the other hand,


in the Edge approach there are more DES processes to control, given the num

ber of modules per application, and this impacts YAFS’ runtime. Despite that


YAFS, on average, requires more time to complete the simulations, the details of


the results gathered during the simulation could contrail the extra time. YAFS


keeps all the events between modules in a raw file that could be used to com

41


pute different metrics and some useful correlations depending on the scenarios


simulated.


An additional fact regarding the CPU usage lays on parallel execution.


Even though a multi-thread behavior was reported by _psrecord_ for iFogSim


and CloudSimSDN, the applications and scenarios modeled were executed on a


single thread in the three simulators. As described in Section 6, the multi-thread


conditions reported on the Java-based simulators were generated for some extra


simulators, it is clear that iFogSim focused on reporting energy consumption and


latency; and that CloudSimSDN is slanted to report the service time regarding


CPU and network, as well as, energy consumption. A different strategy is


taken by YAFS, where all the events are stored in a raw format via a CSV


file making possible to compute a widespread amount of metrics (i.e., network


utilization, network delay, response time, waiting time, availability) according


to the requirements of the model simulated.


42


Another essential requirement for Cloud/Fog/IoT simulators is the support


offered to deal with topology infrastructure. iFogSim just supports tree infras

tructures for communications, and this aspect limits the use of this simulator


for complex and more diverse scenarios; on the other hand, CloudSimSDN and


YAFS have support for diverse kinds of topologies. Particularly, YAFS also


supports dynamic topologies where entities and network links can be created


or removed during the simulation. Thus, these two last simulators could be


All three evaluated simulators showed strengths and weaknesses, and are


more fitted for a given type of simulation. CloudSimSDN is more suited for ex

periments aimed at evaluating the network infrastructure; particularly, the pos

sibility to define the physical topology, the virtual networks, and the workloads


separately, making it useful to validate Virtual Network Embedding (VNE)


mechanisms, as well as, perform experiments related to SDN environments.


iFogSim and YAFS are more inclined to experiments designed to assess the


43


performance of an application in Cloud/Fog environments. iFogSim has better


support regarding the simulation of algorithms and mechanisms that require


measurements of resource consumption inside VMs; on the other hand, YAFS


focuses on appraising the impact of population and placement of application


modules in a communication infrastructure, which is enhanced by the possibility


of including complex network theory and dynamic topologies in the simulations.


The final choice of the proper Fog simulator to use will depend on the goals of


an arbitrary topology. The modular application model is the most adopted one


(iFogSim, YAFS, FogTorch _π_, and EdgeCloudSim). According to the citation


count, iFogSim is the most used Cloud/Fog simulation tool, while EmuFog is


the least used following the same criteria (citation count).


Furthermore, a practical assessment was carried out for three of these tools,


namely: iFogSim, CloudSimSDN, and YAFS. This evaluation allowed to com

44


pare these tools regarding their execution time and resource consumption (CPU


and memory). The evaluation comprises different application types and place

ment policies, to try to encompass a broader range of realistic scenarios for the


Cloud to Fog to IoT continuum. YAFS was the most time-consuming simulator.


On the other hand, YAFS was the simulator that consumed the lesser amount


of resources, with iFogSim being the simulator that consumed more resources.


In general, CloudSimSDN is more oriented for assessing of infrastructure,


**Acknowledgements**


David Perez Abreu and Karima Velasquez wish to acknowledge the Por

tuguese funding institution FCT - Foundation for Science and Technology for


supporting their research under the Ph.D. grants _≪_ SFRH/BD/117538/2016 _≫_


and _≪_ SFRH/BD/119392/2016 _≫_ respectively.


45


The work presented in this paper was partially carried out in the scope of


the projects: _≪_ MobiWise: From mobile sensing to mobility advising _≫_ (P2020


SAICTPAC/0011/2015), co-financed by COMPETE 2020, Portugal 2020 - Op

erational Program for Competitiveness and Internationalization (POCI), Euro

pean Unions ERDF (European Regional Development Fund) and the Portuguese


Foundation for Science and Technology (FCT); _≪_ DenseNet PTDC/EEI-SCR/6453/2014 _≫_


via Foundation for Science and Technology (FCT); and _≪_ Project 5G with


[4] K. Velasquez, D. P. Abreu, M. R. M. Assis, C. Senna, D. F. Aranha, L. F.


Bittencourt, N. Laranjeiro, M. Curado, M. Vieira, E. Monteiro, E. Madeira,


Fog orchestration for the internet of everything: state-of-the-art and re

search challenges, Journal of Internet Services and Applications 9 (1) (2018)


1–23. `doi:10.1186/s13174-018-0086-3` .


46


[5] F. Fakhfakh, H. H. Kacem, A. H. Kacem, Simulation tools for cloud com

puting: A survey and comparative study, in: 2017 IEEE/ACIS 16th Inter

national Conference on Computer and Information Science (ICIS), IEEE,


Wuhan, China, 2017, pp. 221–226. `doi:10.1109/ICIS.2017.7959997` .


[6] J. Byrne, S. Svorobej, K. Giannoutakis, D. Tzovaras, P. Byrne, P.

O. stberg, A. Gourinovitch, T. Lynn, A review of cloud computing


simulation platforms and related environments, in: Closer 2017: The


[10] B. Wickremasinghe, R. N. Calheiros, R. Buyya, Cloudanalyst: A cloudsim

based visual modeller for analysing cloud computing environments and


applications, in: 2010 24th IEEE International Conference on Advanced


Information Networking and Applications, IEEE, Perth, WA, Australia,


2010, pp. 446–452. `doi:10.1109/AINA.2010.32` .


[11] A. S. Kushwaha, B. Alam, G. Kaur, Observation of energy efficiency in


47


green cloud simulator, in: 2016 6th International Conference - Cloud Sys

tem and Big Data Engineering (Confluence), IEEE, Noida, India, 2016, pp.


135–140. `doi:10.1109/CONFLUENCE.2016.7508102` .


[12] S. Lim, B. Sharma, G. Nam, E. K. Kim, C. R. Das, MDCSim: A multi-tier


data center simulation, platform, in: 2009 IEEE International Conference


on Cluster Computing and Workshops, IEEE, New Orleans, LA, USA,


2009, pp. 1–9. `doi:10.1109/CLUSTR.2009.5289159` .


many, 2011, pp. 305–313. `doi:10.1007/978-3-642-21878-1_38` .


[17] M. Tighe, G. Keller, M. Bauer, H. Lutfiyya, Dcsim: A data centre simula

tion tool for evaluating dynamic virtualized resource management, in: 2012


8th international conference on network and service management (cnsm)


and 2012 workshop on systems virtualiztion management (svm), IEEE, Las


Vegas, NV, USA, 2012, pp. 385–392.


48


[18] J. Jung, H. Kim, Mr-cloudsim: Designing and implementing mapreduce


computing model on cloudsim, in: 2012 International Conference on ICT


Convergence (ICTC), IEEE, Jeju Island, South Korea, 2012, pp. 504–509.


`doi:10.1109/ICTC.2012.6387186` .


[19] M. Shiraz, A. Gani, R. H. Khokhar, E. Ahmed, An extendable simulation


framework for modeling application processing potentials of smart mobile


devices for mobile cloud computing, in: 2012 10th International Conference


aware federated cloud simulation framework, in: Proceedings of the 2Nd In

ternational Workshop on CrossCloud Systems, CCB ’14, ACM, Bordeaux,


France, 2014, pp. 3:1–3:5. `doi:10.1145/2676662.2676674` .


[24] A. Zhou, S. Wang, Q. Sun, H. Zou, F. Yang, Ftcloudsim: A simulation


tool for cloud service reliability enhancement mechanisms, in: Proceedings


49


Demo &#38; Poster Track of ACM/IFIP/USENIX International Middle

ware Conference, MiddlewareDPT ’13, ACM, Beijing, China, 2013, pp.


2:1–2:2. `doi:10.1145/2541614.2541616` .


[25] W. Chen, E. Deelman, Workflowsim: A toolkit for simulating scientific


workflows in distributed environments, in: 2012 IEEE 8th International


Conference on E-Science, IEEE, Chicago, IL, USA, 2012, pp. 1–8. `doi:`


`10.1109/eScience.2012.6404430` .


IEEE, Islamabad, Pakistan, 2014, pp. 208–213. `doi:10.1109/FIT.2014.`


`47` .


[30] P. Suryateja, A comparative analysis of cloud simulators, International


Journal of Modern Education and Computer Science 8 (4) (2016) 64–71.


`doi:10.5815/ijmecs.2016.04.08` .


50


[31] H. Gupta, A. VahidDastjerdi, S. K. Ghosh, R. Buyya, ifogsim: A toolkit


for modeling and simulation of resource management techniques in the


internet of things, edge and fog computing environments, Journal of Soft

ware: Practice and Experience. Wiley. 47 (9) (2017) 1275–1296. `doi:`


`10.1002/spe.2509` .


[32] T. Qayyum, A. W. Malik, M. A. Khan Khattak, O. Khalid, S. U. Khan,


Fognetsim++: A toolkit for modeling and simulation of distributed fog en

[36] R. Mayer, L. Graser, H. Gupta, E. Saurez, U. Ramachandran, Emufog:


Extensible and scalable emulation of large-scale fog computing infrastruc

tures, in: 2017 IEEE Fog World Congress (FWC), IEEE, Santa Clara, CA,


USA, 2017, pp. 1–6. `doi:10.1109/FWC.2017.8368525` .


[37] A. Coutinho, F. Greve, C. Prazeres, J. Cardoso, Fogbed: A rapid

prototyping emulation environment for fog computing, in: 2018 IEEE Inter

51


national Conference on Communications (ICC), IEEE, Kansas City, MO,


USA, 2018, pp. 1–7. `doi:10.1109/ICC.2018.8423003` .


[38] T. Pflanzner, A. Kertesz, B. Spinnewyn, S. Latr, Mobiotsim: Towards a


mobile iot device simulator, in: 2016 IEEE 4th International Conference


on Future Internet of Things and Cloud Workshops (FiCloudW), IEEE,


Vienna, Austria, 2016, pp. 21–27. `doi:10.1109/W-FiCloud.2016.21` .


`1109/JIOT.2017.2701408` .


[45] J. Byrne, S. Svorobej, A. Gourinovitch, D. M. Elango, P. Liston, P. J.


Byrne, T. Lynn, RECAP simulator: Simulation of cloud/edge/fog comput

ing scenarios, in: 2017 Winter Simulation Conference (WSC), IEEE, Las


Vegas, NV, USA, 2017, pp. 4568–4569. `doi:10.1109/WSC.2017.8248208` .


52


[46] N. Mohan, J. Kangasharju, Edge-fog cloud: A distributed cloud for internet


of things computations, in: 2016 Cloudification of the Internet of Things


(CIoT), IEEE, Paris, France, 2016, pp. 1–6. `doi:10.1109/CIOT.2016.`


`7872914` .


[47] K. Hong, D. Lillethun, U. Ramachandran, B. Ottenw¨alder, B. Koldehofe,


Mobile fog: A programming model for large-scale applications on the inter

net of things, in: Proceedings of the Second ACM SIGCOMM Workshop


Cloud Computing and Big Data Analysis (ICCCBDA), IEEE, Chengdu,


China, 2018, pp. 522–526. `doi:10.1109/ICCCBDA.2018.8386571` .


[52] B. Lantz, B. Heller, N. McKeown, A Network in a Laptop: Rapid Proto

typing for Software-Defined Networks, in: Hotnets 2010, ACM, Monterey,


California, 2010, pp. 1–6. `doi:10.1145/1868447.1868466` .


53


[53] H. Gupta, A. VahidDastjerdi, S. K. Ghosh, R. Buyya, iFogSim - GitHub


Repository, `https://github.com/Cloudslab/iFogSim`, accessed: 2019

02-24 (2019).


[54] M. M. Mahmoud, J. J. Rodrigues, K. Saleem, J. Al-Muhtadi, N. Ku

mar, V. Korotaev, Towards energy-aware fog-enabled cloud of things


for healthcare, Computers & Electrical Engineering 67 (1) (2018) 58–69.


`doi:10.1016/j.compeleceng.2018.02.047` .


heuristic in fog computing environment, in: On the Move to Meaningful In

ternet Systems. OTM 2018 Conferences, Springer International Publishing,


Valletta, Malta, 2018, pp. 241–257. `doi:10.1007/978-3-030-02671-4_`


`14` .


[59] S. Shukla, M. F. Hassan, L. T. Jung, A. Awang, M. K. Khan, A 3-tier


architecture for network latency reduction in healthcare internet-of-things


54


using fog computing and machine learning, in: Proceedings of the 2019 8th


International Conference on Software and Computer Applications, ICSCA


’19, ACM, Penang, Malaysia, 2019, pp. 522–528. `doi:10.1145/3316615.`


`3318222` .


[60] P. G. Vinueza Naranjo, E. Baccarelli, M. Scarpiniti, Design and energy

efficient resource management of virtualized networked fog architectures for


the real-time support of iot applications, The Journal of Supercomputing


efficient dynamic overbooking in sdn-based cloud data centers, IEEE Trans

actions on Sustainable Computing 2 (2) (2017) 76–89. `doi:10.1109/`


`TSUSC.2017.2702164` .


[66] J. Son, R. Buyya, Latency-aware virtualized network function provisioning


for distributed edge clouds, Journal of Systems and Software 152 (1) (2019)


24–31. `doi:10.1016/j.jss.2019.02.030` .


55


[67] A. Fischer, J. F. Botero, M. T. Beck, H. de Meer, X. Hesselbach, Virtual


network embedding: A survey, IEEE Communications Surveys Tutorials


15 (4) (2013) 1888–1906. `doi:10.1109/SURV.2013.013013.00155` .


[68] I. Lera, C. Guerrero, C. Juiz, YAFS: A simulator for IoT scenarios in fog


computing, CoRR abs/1902.01091. `arXiv:1902.01091` .


URL `http://arxiv.org/abs/1902.01091`


GitHub Repository, https://github.com/emufog/emufog, accessed: 2019

01-02 (2019).


[74] A. Medina, A. Lakhina, I. Matta, J. Byers, BRITE: an approach to uni

versal topology generation, in: MASCOTS 2001, Proceedings Ninth Inter

national Symposium on Modeling, Analysis and Simulation of Computer


56


and Telecommunication Systems, IEEE, Cincinnati, OH, USA, 2001, pp.


346–353. `doi:10.1109/MASCOT.2001.948886` .


[75] CAIDA, Center for Applied Internet Data Analysis, `http://www.caida.`


`org`, accessed: 2019-01-03 (2019).


[76] L. Grases, Design and Implementation of an Evaluation Testbed for Fog


Computing Infrastructure and Applications, Master’s thesis, Institute of


[81] C. Sonmez, A. Ozgovde, C. Ersoy, EdgeCloudSim - GitHub Repository,


http://bit.do/edgecs, accessed: 2019-04-14 (2019).


[82] C. Sonmez, A. Ozgovde, C. Ersoy, EdgeCloudSim: An environment for per

formance evaluation of edge computing systems, Transactions on Emerging


Telecommunications Technologies 29 (11) (2018) 1–17. `doi:10.1002/ett.`


`3493` .


57


[83] C. Sonmez, A. Ozgovde, C. Ersoy, Fuzzy workload orchestration for edge


computing, IEEE Transactions on Network and Service Management 16 (2)


(2019) 769–782. `doi:10.1109/TNSM.2019.2901346` .


[84] S. B. Ousmane, B. C. S. Mbacke, N. Ibrahima, A game theoretic approach


for virtual machine allocation security in cloud computing, in: Proceedings


of the 2Nd International Conference on Networking, Information Systems


& Security, NISS19, ACM, Rabat, Morocco, 2019, pp. 47:1–47:6. `doi:`


(2019).


[89] G. Groups, CloudSim - Google community group,


https://groups.google.com/forum/#!forum/cloudsim, accessed: 2019

05-10 (2019).


[90] I. Lera, C. Guerrero, YAFS Documentation - Release 3.0,


http://bit.do/yafsdoc, accessed: 2019-03-11 (2019).


58


[91] Abreu, David Perez and Velasquez, Karima and Curado, Marilia and Mon

teiro, Edmundo, A survey of Cloud/Fog simulators - GitLab Repository,


https://git.dei.uc.pt/dabreu/FogSimulatorsSurvey.git, accessed: 2019-07

08 (2019).


[92] R. N. Calheiros, R. Ranjan, A. Beloglazov, C. A. F. De Rose,


R. Buyya, CloudSim   - GitHub Repository, `https://github.com/`


`Cloudslab/cloudsim`, accessed: 2019-06-14 (2019).


59


**Appendix A. Simulation results’ details**


Tables A.6, A.7, and A.8 present the conglomerate results (i.e., the aver

age of the 30 simulations) for execution time, CPU, and memory consumption


respectively in each scenario. On the tables, _NaN_ is shown in the case that


the experiment could not be completed, and thus no value is reported. _#Fogs_


refers to the number of Fog nodes used in the scenario (i.e., 4 _,_ 8 _,_ 12 _,_ 16 _,_ 20),


while _#Devs_ identifies the amount of devices per Fog node (i.e., 4 _,_ 8 _,_ 12), giving


60


Table A.6: Simulations’ execution time in iFogSim, CloudSimSDN, and YAFS per each ap

plication in seconds

|#Devs<br>#Fogs|Col2|Col3|eHealth|Col5|Col6|Surveillance|Col8|Col9|VRGame|Col11|Col12|
|---|---|---|---|---|---|---|---|---|---|---|---|
|_#Fogs_<br>_#Devs_|_#Fogs_<br>_#Devs_|_#Fogs_<br>_#Devs_|_4_|_8_|_12_|_4_|_8_|_12_|_4_|_8_|_12_|
|**iFogSim**|_Cloud_|_4_|2.74|3.48|4.23|2.58|3.62|4.38|3.87|7.09|9.99|
|**iFogSim**|_Cloud_|_8_|3.35|5.08|6.68|3.57|5.97|8.64|7.65|17.64|NaN|
|**iFogSim**|_Cloud_|_12_|4.42|7.38|9.97|4.65|9.21|13.01|12.58|NaN|NaN|
|**iFogSim**|_Cloud_|_16_|5.31|9.14|12.81|5.97|11.75|16.25|20.1|NaN|NaN|
|**iFogSim**|_Cloud_|_20_|6.22|11.24|15.89|7.52|14.16|19.66|NaN|NaN|NaN|
|**iFogSim**|_Edge_|_4_|2.30|2.97|3.87|2.30|3.18|4.01|3.18|7.42|10.64|
|**iFogSim**|_Edge_|_8_|2.94|4.31|5.83|3.12|5.06|7.18|5.09|18.21|NaN|
|**iFogSim**|_Edge_|_12_|3.65|5.69|8.65|4.2|7.17|11.27|7.21|NaN|NaN|
|**iFogSim**|_Edge_|_16_|4.38|7.69|11.3|5.11|9.99|15.76|9.82|NaN|NaN|
|**iFogSim**|_Edge_|_20_|5.12|9.51|14.85|6.28|12.65|21.41|NaN|NaN|NaN|
|**CloudSimSDN**|_Cloud_|_4_|1.01|1.21|1.58|0.9|1.48|1.88|0.85|1.13|1.41|
|**CloudSimSDN**|_Cloud_|_8_|1.17|1.94|2.88|1.25|2.19|3.22|1.08|1.73|2.32|
|**CloudSimSDN**|_Cloud_|_12_|1.51|2.88|4.43|1.71|3.28|4.72|1.38|2.24|3.02|
|**CloudSimSDN**|_Cloud_|_16_|1.96|4.15|6.88|2.22|4.32|6.47|1.75|2.84|3.67|
|**CloudSimSDN**|_Cloud_|_20_|2.40|5.40|9.39|2.84|5.43|8.32|2.05|3.28|4.79|
|**CloudSimSDN**|_Edge_|_4_|0.78|1.10|1.48|0.92|1.41|1.75|0.88|1.25|1.61|
|**CloudSimSDN**|_Edge_|_8_|0.95|1.49|2.09|1.14|2.14|3.12|1.15|1.81|2.42|
|**CloudSimSDN**|_Edge_|_12_|1.07|2.50|3.93|1.76|3.13|4.41|1.42|2.39|3.17|
|**CloudSimSDN**|_Edge_|_16_|1.20|3.02|5.08|2.22|3.84|5.22|1.75|2.86|3.90|
|**CloudSimSDN**|_Edge_|_20_|1.33|3.50|5.80|2.66|4.53|6.25|2.10|3.37|4.57|
|**YAFS**|_Cloud_|_4_|0.98|2.49|4.71|1.13|2.76|5.13|0.98|2.56|4.92|
|**YAFS**|_Cloud_|_8_|2.45|7.77|16.31|2.78|8.42|17.15|2.56|8.03|16.71|
|**YAFS**|_Cloud_|_12_|4.60|16.10|34.91|5.13|16.88|36.12|4.79|16.37|35.34|
|**YAFS**|_Cloud_|_16_|7.46|27.28|60.35|8.19|28.50|62.00|7.78|27.89|61.14|
|**YAFS**|_Cloud_|_20_|11.05|41.60|92.46|11.96|43.03|95.20|11.42|42.05|94.18|
|**YAFS**|_Edge_|_4_|1.89|6.17|13.06|10.43|28.12|50.74|1.75|4.73|9.22|
|**YAFS**|_Edge_|_8_|6.11|22.54|50.07|33.81|101.38|192.84|4.71|14.99|31.41|
|**YAFS**|_Edge_|_12_|12.65|49.32|110.81|69.77|220.76|428.88|9.05|30.87|67.54|
|**YAFS**|_Edge_|_16_|21.66|85.61|195.99|119.24|384.88|751.21|14.69|52.51|116.59|
|**YAFS**|_Edge_|_20_|32.72|132.33|301.84|181.92|593.24|1181.62|21.65|79.11|178.02|



61


Table A.7: Simulations’ CPU consumption in iFogSim, CloudSimSDN, and YAFS per each


application in %

|#Devs<br>#Fogs|Col2|Col3|eHealth|Col5|Col6|Surveillance|Col8|Col9|VRGame|Col11|Col12|
|---|---|---|---|---|---|---|---|---|---|---|---|
|_#Fogs_<br>_#Devs_|_#Fogs_<br>_#Devs_|_#Fogs_<br>_#Devs_|_4_|_8_|_12_|_4_|_8_|_12_|_4_|_8_|_12_|
|**iFogSim**|_Cloud_|_4_|339.24|328.62|314.34|324.93|272.76|247.36|247.65|197.63|197.88|
|**iFogSim**|_Cloud_|_8_|311.70|282.27|256.49|276.47|225.76|223.71|193.60|160.27|NaN|
|**iFogSim**|_Cloud_|_12_|305.51|259.69|224.12|238.88|223.08|200.29|171.60|NaN|NaN|
|**iFogSim**|_Cloud_|_16_|276.28|234.67|212.34|229.43|204.64|186.90|156.30|NaN|NaN|
|**iFogSim**|_Cloud_|_20_|257.63|223.77|207.11|225.27|195.34|175.54|NaN|NaN|NaN|
|**iFogSim**|_Edge_|_4_|335.46|314.87|302.89|328.62|300.33|261.45|291.22|197.38|198.42|
|**iFogSim**|_Edge_|_8_|308.70|268.28|239.50|289.24|245.45|215.74|238.95|160.83|NaN|
|**iFogSim**|_Edge_|_12_|285.96|240.08|223.83|267.46|216.11|198.55|205.85|NaN|NaN|
|**iFogSim**|_Edge_|_16_|263.88|238.43|208.09|241.90|210.99|181.20|195.56|NaN|NaN|
|**iFogSim**|_Edge_|_20_|246.58|218.28|196.5|229.76|189.71|167.33|NaN|NaN|NaN|
|**CloudSimSDN**|_Cloud_|_4_|210.20|256.50|279.78|222.62|273.17|270.08|211.1|258.99|281.38|
|**CloudSimSDN**|_Cloud_|_8_|237.99|278.45|265.88|259.82|259.09|235.39|255.51|304.58|286.55|
|**CloudSimSDN**|_Cloud_|_12_|269.21|259.70|217.21|289.72|233.91|219.03|287.34|317.65|256.33|
|**CloudSimSDN**|_Cloud_|_16_|266.73|250.90|198.99|271.61|221.69|189.52|308.37|288.45|239.70|
|**CloudSimSDN**|_Cloud_|_20_|245.35|215.89|171.00|265.23|203.68|171.06|309.03|260.34|205.79|
|**CloudSimSDN**|_Edge_|_4_|189.58|228.52|256.18|220.11|266.77|259.89|210.41|265.98|283.75|
|**CloudSimSDN**|_Edge_|_8_|226.08|266.24|253.44|247.73|263.90|217.52|257.29|284.22|258.71|
|**CloudSimSDN**|_Edge_|_12_|239.46|245.67|211.27|263.89|238.34|211.32|277.57|276.37|250.58|
|**CloudSimSDN**|_Edge_|_16_|262.18|239.44|194.39|263.93|231.10|196.48|293.43|281.07|240.53|
|**CloudSimSDN**|_Edge_|_20_|269.22|226.46|193.10|251.11|223.39|187.31|283.47|258.25|232.30|
|**YAFS**|_Cloud_|_4_|97.38|99.18|99.59|98.44|99.31|99.67|98.12|99.31|99.63|
|**YAFS**|_Cloud_|_8_|99.20|99.75|99.87|99.33|99.78|99.89|99.24|99.77|99.88|
|**YAFS**|_Cloud_|_12_|99.56|99.86|99.93|99.66|99.88|99.94|99.65|99.87|99.93|
|**YAFS**|_Cloud_|_16_|99.70|99.93|99.95|99.78|99.94|99.96|99.76|99.93|99.96|
|**YAFS**|_Cloud_|_20_|99.83|99.91|99.96|99.82|99.95|99.97|99.83|99.94|99.97|
|**YAFS**|_Edge_|_4_|99.01|99.68|99.77|99.82|99.92|99.95|99.08|99.59|99.79|
|**YAFS**|_Edge_|_8_|99.68|99.92|99.95|99.93|99.97|99.98|99.62|99.87|99.93|
|**YAFS**|_Edge_|_12_|99.85|99.95|99.98|99.96|99.98|99.98|99.79|99.93|99.96|
|**YAFS**|_Edge_|_16_|99.90|99.97|99.97|99.97|99.98|99.99|99.87|99.95|99.97|
|**YAFS**|_Edge_|_20_|99.93|99.98|99.98|99.98|99.98|99.98|99.92|99.97|99.98|



62


Table A.8: Simulations’ memory consumption in iFogSim, CloudSimSDN, and YAFS per each


application in MB

|#Devs<br>#Fogs|Col2|Col3|eHealth|Col5|Col6|Surveillance|Col8|Col9|VRGame|Col11|Col12|
|---|---|---|---|---|---|---|---|---|---|---|---|
|_#Fogs_<br>_#Devs_|_#Fogs_<br>_#Devs_|_#Fogs_<br>_#Devs_|_4_|_8_|_12_|_4_|_8_|_12_|_4_|_8_|_12_|
|**iFogSim**|_Cloud_|_4_|227.83|276.44|339.42|250.98|349.24|436.16|282.62|431.59|559.62|
|**iFogSim**|_Cloud_|_8_|277.67|407.53|525.49|357.32|549.55|676.33|415.06|547.42|NaN|
|**iFogSim**|_Cloud_|_12_|350.01|538.70|671.48|449.97|685.01|787.41|499.74|NaN|NaN|
|**iFogSim**|_Cloud_|_16_|425.09|635.10|742.10|541.14|767.59|844.61|569.24|NaN|NaN|
|**iFogSim**|_Cloud_|_20_|491.97|691.24|831.32|620.09|802.18|950.50|NaN|NaN|NaN|
|**iFogSim**|_Edge_|_4_|215.38|265.87|327.02|209.34|277.84|349.09|236.55|429.56|547.13|
|**iFogSim**|_Edge_|_8_|253.03|391.40|538.27|283.82|425.68|562.47|341.96|545.76|NaN|
|**iFogSim**|_Edge_|_12_|329.38|540.67|719.71|358.58|567.12|707.36|437.05|NaN|NaN|
|**iFogSim**|_Edge_|_16_|402.17|653.05|859.66|439.66|676.06|818.82|515.70|NaN|NaN|
|**iFogSim**|_Edge_|_20_|474.23|773.60|921.87|499.63|746.66|920.23|NaN|NaN|NaN|
|**CloudSimSDN**|_Cloud_|_4_|96.18|108.18|118.02|96.97|115.85|125.26|96.25|110.25|115.27|
|**CloudSimSDN**|_Cloud_|_8_|100.82|126.33|139.79|106.02|133.10|143.98|104.66|122.89|130.87|
|**CloudSimSDN**|_Cloud_|_12_|110.63|141.77|155.94|123.07|148.52|159.42|112.86|136.92|141.37|
|**CloudSimSDN**|_Cloud_|_16_|126.15|167.21|176.93|134.37|164.48|168.01|123.10|151.36|150.14|
|**CloudSimSDN**|_Cloud_|_20_|139.15|165.93|184.31|155.01|165.94|177.38|138.45|144.63|159.17|
|**CloudSimSDN**|_Edge_|_4_|91.10|98.99|114.41|95.78|106.9|116.94|96.66|107.00|118.33|
|**CloudSimSDN**|_Edge_|_8_|98.50|115.25|130.11|99.58|128.69|135.67|101.64|123.25|132.67|
|**CloudSimSDN**|_Edge_|_12_|99.60|139.80|152.47|116.80|136.39|151.14|107.9|136.77|145.93|
|**CloudSimSDN**|_Edge_|_16_|105.88|154.34|163.12|120.79|157.35|157.62|117.59|151.50|155.39|
|**CloudSimSDN**|_Edge_|_20_|111.09|152.15|166.10|142.80|155.81|159.84|132.97|145.14|160.73|
|**YAFS**|_Cloud_|_4_|118.30|121.13|123.81|119.44|122.49|125.24|120.24|125.56|130.46|
|**YAFS**|_Cloud_|_8_|121.10|126.77|132.20|122.26|128.32|133.66|125.36|135.59|145.06|
|**YAFS**|_Cloud_|_12_|123.79|132.64|140.89|125.18|134.06|142.34|130.41|145.46|160.09|
|**YAFS**|_Cloud_|_16_|126.50|138.51|149.31|128.02|139.75|150.76|135.40|155.53|174.64|
|**YAFS**|_Cloud_|_20_|129.43|143.99|157.69|130.90|145.50|159.15|140.41|165.39|189.27|
|**YAFS**|_Edge_|_4_|116.07|116.62|117.06|116.49|134.89|159.48|120.53|126.08|131.45|
|**YAFS**|_Edge_|_8_|116.63|117.55|118.51|117.12|154.26|203.23|126.11|136.68|147.33|
|**YAFS**|_Edge_|_12_|117.13|118.67|120.08|117.92|173.61|246.92|131.29|147.47|163.31|
|**YAFS**|_Edge_|_16_|117.47|119.84|121.54|118.75|193.13|290.49|136.61|158.23|178.93|
|**YAFS**|_Edge_|_20_|118.04|120.72|122.75|119.56|212.20|334.3|142.07|168.72|194.94|



63


