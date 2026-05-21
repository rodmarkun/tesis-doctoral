Received: 11 December 2018 Revised: 28 May 2019 Accepted: 3 July 2019


[DOI: 10.1002/ett.3710](https://doi.org/10.1002/ett.3710)


**S P E C I A L I S S U E A R T I C L E**

# **Edge computing in smart health care systems: Review,** **challenges, and research directions**


**Morghan Hartmann** **Umair Sajid Hashmi** **Ali Imran**



AI4Networks Lab, School of Electrical and

Computer Engineering, University of

Oklahoma, Tulsa, Oklahoma


**Correspondence**
Morghan Hartmann, AI4Networks Lab,
School of Electrical and Computer
Engineering, University of Oklahoma,

Tulsa, OK 74135.

Email: morghan.s.hartmann-1@ou.edu


**Funding information**

National Science Foundation,

Grant/Award Number: 1619346, 1559483,

1718956 and 1730650


**1** **INTRODUCTION**



**Abstract**


Today, patients are demanding a newer and more sophisticated health care sys

tem, one that is more personalized and matches the speed of modern life. For

the latency and energy efficiency requirements to be met for a real-time collec

tion and analysis of health data, an edge computing environment is the answer,


combined with 5G speeds and modern computing techniques. Previous health

care surveys have focused on new fog architecture and sensor types, which leaves


untouched the aspect of optimal computing techniques, such as encryption,


authentication, and classification that are used on the devices deployed in an

edge computing architecture. This paper aims first to survey the current and


emerging edge computing architectures and techniques for health care applica

tions, as well as to identify requirements and challenges of devices for various

use cases. Edge computing application primarily focuses on the classification of


health data involving vital sign monitoring and fall detection. Other low-latency


applications perform specific symptom monitoring for diseases, such as gait

abnormalities in Parkinson's disease patients. We also present our exhaustive


review on edge computing data operations that include transmission, encryp

tion, authentication, classification, reduction, and prediction. Even with these

advantages, edge computing has some associated challenges, including require

ments for sophisticated privacy and data reduction methods to allow comparable


performance to their Cloud-based counterparts, but with lower computational

complexity. Future research directions in edge computing for health care have


been identified to offer a higher quality of life for users if addressed.



In terms of computing power and response time, modern and next-generation health care provide a multitude of services that have created a new set of requirements. In order to function at the peak of their ability, these newer devices
require swift and energy-efficient computing, greater storage capacity, and location awareness that traditional cloud computing cannot cope with. [1,2] Perhaps the most promising technology, proposed first by Bonomi et al, [3] is fog computing,
which is sometimes termed “edge computing” due to fog referring to the movement of computing to the edge of the
network. The predecessor of edge computing, mobile cloud computing (MCC), is characterized by high data transmission costs, long response times, and limited coverage. Two similar computing methods, cloudlet and local cloud, offer
inferior quality of service (QoS) for new devices. The high costs associated with data transmission come from the high
network traffic, which affects the transmission times. [4] Although cloudlet-based solutions have lower latency than MCC,
they still fail to secure the needed mobility for devices because of limited Wi-Fi coverage. [1] Many works have compared


_Trans Emerging Tel Tech_ . 2019;e3710. wileyonlinelibrary.com/journal/ett © 2019 John Wiley & Sons, Ltd. **1 of 25**

https://doi.org/10.1002/ett.3710


**2 of 25** HARTMANN ET AL .


the performance of cloud-based and edge-based computing and found that only edge-based computing can fulfill modern requirements for latency, [5,6] mobility, [7-9] and energy efficiency. [10] In one instance, [5] the use of cloud-only computing in
video analytics resulted in a doubled response time compared with client-only computing. The improved performance of
edge computing compared with traditional cloud computing can be utilized especially by the health care sector for many
applications. Edge-based solutions provide the framework for reduced latency for time-dependent solutions, such as vital
sign monitoring [7,9] or fall detection for the elderly. [11,12] They can also give users added security compared to traditional
computing, which allows for blood pressure, heart rate, blood sugar, and health history data to be transmitted to caregivers
via a connected system. [7,8,13] As a result of improvement in tracking and mobility that comes with edge computing systems, health providers can care for people with chronic illnesses in their own homes using ambient sensors placed around
their homes in conjunction with wearable vital sign sensors. [14,15] These sensors can collect location-dependent data, both
indoor and outdoor, which allows health care workers to determine whether a patient is in danger. Health care can now
become a personalized service, tailored specifically to each individual and their needs. To properly provide real-time quality service to patients, the edge devices and nodes need data operations to perform with low latency, energy efficiency,
location awareness, and a high level of security. The identification of specific data operation techniques that allow for
quality performance of an edge-based health care system is the main goal of this survey. In turn, this information can be
used to provide the optimal classification, authentication, encryption, and data reduction methods for the deployment of
an edge device. In the remaining sections of this paper, various topics will be discussed, including the following.


**•**
Review of current surveys on health care

**•**
A background of health care applications and their quality-of-experience requirements for future edge
computing–based health care systems. These requirements include low cost, low latency, high level of security,
location awareness, and energy efficiency.

**•**
A discussion of cloud and cloudlet-based solutions and their outdated capabilities

**•**
Edge-based solutions and their architecture, benefits, and enabled applications

**•**
Taxonomy of edge computing–enabled health care classified by data operation and meeting the 5G performance targets

**•**
Open research areas and issues


**2** **PAST WORK AND CONTRIBUTIONS**


Health care–related technology surveys have appeared in publications since the early 2000s. These legacy surveys, however, do not take into account recent growth in the Internet of Things (IoT), fog computing, 5G, and requirements
associated with these areas. Table 1 represents an overview of the different attributes covered in past health care surveys,
as well as new attributes added by this survey. These attributes cover different aspects of IoT-based health care, such as
security, energy efficiency, and cost. More recent surveys that do consider these new topics in the health care domain
tend to focus on the types of available monitoring that edge computing provides, such as EEG, heart rate monitoring,
and fall detection. Architecture types, including the communications standards and platforms used by these applications,
is another popular topic. However, discussion of specific computing techniques was left untouched in the existing surveys. This survey provides an exhaustive review of the most recent literature on optimal computing techniques for edge
computing platforms and details on how each of the health care requirements are fulfilled.
Apart from the health care surveys shown in Table 1, there is a considerable number of surveys [26-36] solely focusing on
mobile edge computing (MEC) applications. Although these surveys cover extensive topics in edge computing, they fall
short on providing enough considerations for the requirements that are specific to health care. These surveys also fail to
outline actual computing techniques that can aid in the creation of an edge computing system for health care. Computing
techniques cannot be overlooked as it is a major part of deployment success for health care edge/fog applications.The
unique contributions of this survey are as follows:


**•**
This paper identifies a needed shift from centralized cloud architectures to distributed fog- and edge-based architectures
that better meet the needs of a modern health care system with an excess of medical data as compared to legacy systems.
For this purpose, we have created a taxonomy to clearly identify the literature related to 5G performance targets that
can support these health care applications.

**•**
This paper gives a short description of the evolution of health care services offered throughout the 21st century,
their shortcomings, and how low-latency networks enable efficient remote medical monitoring in the next-generation
5G-enabled health care systems.


HARTMANN ET AL . **3 of 25**


**4 of 25** HARTMANN ET AL .


**•**
This paper goes beyond existing surveys in health care by offering a comprehensive review on research done in the
state-of-the-art low-latency, energy-efficient, and secure computing for health care edge devices. This is categorized by
type of data operation, including transmission, encryption, authentication, classification, data reduction, and prediction. Metrics for each category are discussed and techniques are compared for optimal performance. This comparison
can serve as a benchmark for identification of the ideal edge computing techniques in a given deployment scenario.

**•**
This paper presents comprehensive discussion on challenges in edge computing for health care and identifies the
research directions therein. Notably, it discusses the three primary challenges faced by health care edge computing:
(1) coping with large data sets produced by medical sensors, (2) the legal issues associated with a patient's personal
medical data, and (3) the integration of artificial intelligence in a 5G environment.


**3** **EVOLUTION OF HEALTH CARE COMPUTING**


This section discusses preliminaries of health care computing and motives for progressing from centralized cloud computing to a more distributed architecture, which is the basis of edge and fog computing. Figure 1 shows this shift from legacy
medical technology to an edge-enabled vision of health care. Also discussed are the specific qualifiers of edge health care
in terms of cost, energy efficiency, and quality of experience.


**3.1** **Health care application types**


There are several ways of categorizing health care applications. They can be grouped by device type, data type, or by
specific use cases. Based on use cases, the main health care classes are the following:


**•**
Real-time health monitoring

**•** Emergency management systems

**•** Health-aware mobile devices

**•** Health care information dissemination


Real-time health monitoring can utilize multiple platforms simultaneously. As an example, health monitoring of vital
signs can be done on a smartphone device, [8] wearable sensors, [7] or both, [14] which can be seen from Figure 2. Emergency
monitoring systems are similar to real-time health monitoring except that they generate an alarm when a patient's vitals
drop below a certain threshold. With the advent of advanced mobile devices, patients are equipped with diagnostic faculties in the palm of their hand. Health care information is readily available on many websites, and now, through mobile
devices, personalized applications further provide health information and advice for patients, especially regarding specific
chronic illnesses. [37,38] Modern health care also comes in different forms for the user:


**•** Wearable sensors

**•**
Smartphone-based sensors

**•** Ambient sensors


Wearable sensors can detect heart rate abnormalities, blood pressure, body temperature, or glucose levels faster than
legacy technologies, such as finger prick glucose testers. Sensor data from an edge computing application is commonly
sent longer distances to a server. Smartphones are capable of harnessing built-in sensors, such as the microphone or
gyroscope, for medical purposes. [39,40] Unlike wearable and smartphone-based sensors, which are physically closer to the
patient, ambient sensors are placed around a room or number of rooms to collect data on user position without the
patient wearing them. They allow for a greater amount of ease, and this setup is frequently used in applications involving
fall detection or, in dementia cases, for location tracking of the elderly. Ambient sensors can have standalone indoor or
standalone outdoor location capabilities, or both in some specialized sensors.


**3.2** **Cloud-based solutions**


Cloud-only medical architectures comprise of a mobile device, cloud servers, and a network. These components may
have large distances between components, which further aggravates the problem of high latency (shown in Figure 2).
Recently, many medical monitoring solutions have included a comparison between traditional cloud architectures and
a distributed, or fog, approach. When using cloud-only solutions, the data retrieval times are too high for a real-time
emergency scenario, such as fall detection or stroke mitigation, both of which require swift response times from medical
professionals. [8] Frequently sending information to the cloud for computation accounts for higher power consumption and


HARTMANN ET AL . **5 of 25**


**FIGURE 1** Comparison of edge-enabled and legacy health care

















**FIGURE 2** General fog/edge architecture for health care systems. IoT, Internet of Things


costs associated, [2] even more so today, when the amount of data generated by sensors is very large. A typical cloud service
proved to have high latency and low sustained performance compared to distributed computing architecture with several
computing nodes at different geographical locations. [6] Cloud-based solutions also do not offer the user a low-cost mobile
environment, which is required for many of the patient monitoring scenarios. [12]


**3.3** **Edge- and fog-based solutions**


Edge- and fog-based solutions move the data processing closer to the network edge, which allows for faster response
times and increased energy efficiency. Instead of constantly moving data to the cloud for computing operations, which


**6 of 25** HARTMANN ET AL .

















**FIGURE 3** Quality-of-experience literature survey


accounts for the energy costs, data can be mined and processed on edge devices and servers closer to the user. [12] For cases
involving health monitoring, low latency driven by edge and fog solutions allows for emergency medical help to arrive
in a timely manner. Due to the large amount of data traditionally sent to cloud services, privacy and security remains
a key issue, especially in cases where a patient's medical data could be hacked. By distributing information across a fog
instead of concentrating important information in one part of the network, enhanced privacy can be achieved. [41] Ease
in usability in the devices is also important because these sensors must be user friendly enough for untrained personnel
to use correctly for accurate data transmission. The next section addresses the specifics of edge- and fog-based solutions
that have achieved the requirements for the next generation of medical devices. Existing works that focus on each of the
requirements are outlined in Figure 3. The specific requirements addressed are as follows:


**•** Cost

**•**
Low latency

**•**
High-level security/privacy

**•** Location awareness

**•**
Energy efficiency

**•**
Usability


**3.3.1** **Cost**

Of the multitude of challenges associated with implementation of MEC in health care applications, the operating cost for
the provider as well as the user are critical. There are several variants of cost, for instance, high memory usage (function
of encryption block size, key length), sensor power consumption, memory usage, and computational costs. As preservation of client data is of utmost importance in health care applications, comparison of different security models in terms of
key generation time, memory requirements, bandwidth requirement, and encryption/decryption time have been examined in recent literature. [41-43] While maintaining security and privacy of individual patient data is important, it must
be done within manageable computational constraints, both from the perspective of clients' decryption load as well as
the provider's edge computing resources. Identity-based encryption techniques assisted by decryption outsourcing has
been shown to enable small firms to shift the computational burden to the edge at a lower latency cost and throughput
overhead. [44] Another factor to consider in the deployment of tele-health and tele-care services is the expenditures (CAPEX,
OPEX) for a robot-care service provider. One study carried out [45] demonstrated the financial feasibility of a robot-based


HARTMANN ET AL . **7 of 25**


service care deployment architecture in a health care facility. The return on investment is shown to be negative for at
least four years after the deployment based on present estimates. Such a deployment would make a stronger case if it can
outperform human force and yield higher service duration for the same cost. [46]


**3.3.2** **Low latency**

For many health care–related use cases, real-time processing is a key requirement. Fog and edge solutions offer a lower
latency compared to traditional cloud solutions, [47] and some specific elements of the system design allow for this. In
existing fog deployments, an increased number of fog nodes contributes to a lower latency in data transfer. [9] Various edge
mining techniques can also contribute to lowering the amount of time spent transferring data to cloud or fog/edge nodes
for computation or storage. In current literature, the most popular case requiring low latency is elderly monitoring in
homes. In some setups, [48-50] sensors collect patients' data on current body status and transmit to a personal digital assistant
(PDA) or mobile phone, which does local processing and alerts family or emergency services if a fall is detected or a
deviation from healthy heart rate or blood pressure is recorded.


**3.3.3** **High level security/privacy**

Due to the confidential nature of health and location information, it is important to guarantee users a high level of
security. [31] Health information at the edge of the network, often on mobile devices, must be encrypted before transmission
to other nodes. Due to the energy constraints, this must be done in an efficient but effective manner. A large number of
possible computing nodes give rise to new ways of obtaining a patient's information, but at the same time, could allow for
a higher level of privacy due to distribution of vital information. To mitigate the possibility of intrusion, authentication
protocol and trust ratings are used in edge computing applications. [51] A more in-depth review of security mechanisms
is included in a later section of this paper. Patient information intrusion has legal implications in many countries. For
example, in the United States, HIPAA (Health Insurance Portability and Accountability Act of 1996) calls for the safeguard
of health information and any breach of health data could result in a lawsuit. [52]


**3.3.4** **Location awareness**

Location awareness is also a critical requirement for health-related edge computing because it allows for the patient to be
found in case of a health-related emergency. By using localization techniques specifically made for edge applications as
opposed to more expensive GPS location systems, a greater level of accuracy can be achieved. [53] Using only a cloud server
and a simple infrared sensor, a person's position within the home, indoor or outdoor, can be inferred using algorithms.
There are different levels of coverage for location tracking applications. For instance, some [54,55] have systems that allow for
a single room to be monitored, whereas others [56-58] give location awareness for multiple (three to four) rooms in a home.


**3.3.5** **Energy efficiency**
Edge computing continues to outperform cloud computing in terms of energy efficiency. Several works [9,47] show that a
distributed architecture consumes less power than traditional cloud computing. However, with the distributed computing
being performed on smaller devices, a primary concern is developing computing applications that will preserve limited
battery life. Lower energy thresholds can be achieved by carefully creating or choosing encryption schemes and classification techniques for the health care applications. [7,11] Edge mining, which reduces the amount of packets transmitted
to fog or cloud nodes, can also significantly decrease the amount of energy consumed. [59] Proper resource management
can also be a contributor of high energy efficiency. [60,61] In this context, Dey et al [62] proposed a scheme for idle resource
management that aims to utilize free computation slots on smartphones in edge clusters.


**3.3.6** **Usability**

Mobile devices, such as smartphones, have sufficient computing capabilities to run edge computing health care applications. However, these applications must also be easy enough for patients with no medical or technical training to use. For
example, in one study, [11] a smartphone fall detection system design takes into account the changing position of a phone
in a person's pocket. The algorithms that run on the phone are robust to orientation and location of phone on the body.
Other elderly monitoring systems use ambient sensors placed around a room or multiple rooms so that very little human
intervention is needed. Similarly, wearable sensors in health applications must be simplistic in their design and not too
cumbersome for a patient to wear in everyday life. Overall, health edge computing devices must be simple to use, robust
to changes in position, and allow for natural body movements.


**8 of 25** HARTMANN ET AL .


**3.4** **Edge computing trade-offs in health care systems**


Edge computing contributes in improving the health care standards by providing faster and more comprehensive treatment ubiquitously. Through large-scale deployment of health sensors, patient visits to hospitals and clinics can be
reduced, especially through deploying devices that can provide computing capabilities for diagnosis of disease and patient
monitoring. These edge sensor devices can be easily maintained by patients and lead to new data insights on health
care through their continuous monitoring of vital signs. Computing on the edge can also lower data transmission costs
by migrating necessary data from the servers to the edge. Having data in close vicinity also reduces latency issues in
the Cloud platforms. Although edge computing offers many benefits, there are multiple trade-offs and challenges when
using a decentralized approach. Using diverse types of platforms and servers introduces and induces a multitude of challenges that include connectivity, scaling, resource and data management, and reliability of nodes. The integration of
these heterogeneous sensors and nodes would require additional resource and data management techniques on edge
nodes, whereas cloud-based computing only requires one centralized management and processing facility. [31] For seamless connectivity, the interface of multiple coding languages is necessary and is one research area that requires substantial
research and development. As the needs of a health care system become greater, the scale and complexity of work flows
will become more difficult to manage. [63] Potential sources of bottlenecks and constraints in this dynamic system must be
detected and managed in real time. Additionally, these IoT devices have lower computation and storage resources, which
complicates allocation. A recent work [64] introduces the concept of EdgeMesh, which distributes the decision making for
resource and computation management among edge devices within the network. EdgeMesh also has built-in capacity for
resource discovery, which is necessary because IoT devices have limited knowledge of other nearby working platforms.
However, additional work on optimization of the management schemes is essential. Security of personal data is another
challenge that IoT for health care must address before large-scale distribution. [65] Reliability of new communication protocols for IoT usage is not extremely high, which causes failures in the network. [33] Because these failures are not reported
to a centralized body, detection of flaws in an IoT network are difficult to diagnose. Furthermore, there is a dire need
to conduct substantial research in the health care service management sector. The reason is that some medical requests
require urgent attention before others. This requires a predefined protocol for priority services within the distributed
edge network.


**4** **EDGE COMPUTING SOLUTIONS FOR HEALTH CARE**


This section outlines existing solutions for health care edge computing. Figure 4 outlines the basic structure of the section
and includes all of the relevant citations from the main body of the section. The first topic discussed is proposed architectures, where within the architectures are the individual components, including edge device, fog or edge nodes, and
the Cloud, as shown in Figure 5. This figure also shows the locations where the different computations within an edgeor fog-based network take place. These types of operations performed on edge and fog nodes or devices is the topic of
Section 4.2. We discuss in depth the retrieval, encryption, classification, and compression techniques and analyze their
performance in terms of energy efficiency, latency, and accuracy.


**4.1** **Architectures**


General architecture of an edge computing solution typically consists of a user device, sensor, or IoT device, a smartphone
with computing capabilities, and an edge, fog, or cloud computing node. The computing is often distributed between the
user device and the fog node. The relationship between edge and cloud is an important aspect of the architecture. The edge
focuses on fast intervention, whereas the cloud's benefits are realized in terms of long-term data. This relationship brings
about challenges in load balancing and routing on edge and cloud servers. [66] Table 2 shows the general architecture and
the usual types of devices used. A recently proposed architecture [61] includes considerations for an IoT layer in addition to a
fog and cloud layer, which is a common setup in literature for a fog or edge health care system. In this IoT layer, all medical
sensors are operated over an IoT network with each device having a unique identifier. The data are then transferred to
a fog layer via Bluetooth, ZigBee, or Wi-Fi for computations and aggregation. The destination of this medical data is a
data center layer or Cloud for more intensive processing tasks. This common setup allows for computing to be done with
lower latency as compared to a purely centralized approach. The individual components of a common fog computing
environment are outlined in the following subsections.


HARTMANN ET AL . **9 of 25**



**FIGURE 4** Key paper sections. IoT,

Internet of Things; KPI, key performance

indicator











**4.1.1** **User devices**

At the very edge of the network is the user device. Often the user devices can manage some computing before more
power-intensive tasks are performed in a separate edge or fog node. These devices can be categorized in three major
groups-smart devices, legacy medical instruments, and IoT-based sensor kits. Earlier versions of edge computing utilized
low cost devices, such as Nokia mobile phones or PDAs. [78] As companies began releasing smart devices in bulk, smartphones such as the Samsung Galaxy S3 [11] became more affordable for health care applications. Mobile phones can utilize
built-in sensors or microphones to generate health data such as heart rate or to measure detailed heart sounds. Although
the smartphone-based sensors offer ease of usage to patients, it is limited in the variety of sensors that can be embedded in
its hardware. On the other hand, dedicated medical sensors have the capability to generate and handle larger sensor data,
which leads to more accurate diagnoses. Common uses of sensors include heart and respiration rate, blood pressure, and


**10 of 25** HARTMANN ET AL .











**FIGURE 5** Locations of data operations in relation to architecture. IoT, Internet of Things


glucose levels for health monitoring. Additional sensing capabilities include determining motion states, such as activity
type, number of steps, or sleep cycle. [20] The newest trend for health edge computing is the use of IoT devices. These devices
diverge from the traditional sensor category due to their mutual interconnectivity, which is absent in legacy health care
sensors. Multiple devices, sometimes placed across the body, are connected to a network and can also communicate with
each other using different machine-to-machine (M2M) protocols. [23] However, an aspect that has been explored in recent
times is the optimal placement of these sensing devices. Table 2 summarizes common sensor types and placement on the
body for wearable devices in literature. Novel user devices, such as the wireless capsule endoscope (WCE), [79] or specialized prototype device, [80] could also potentially be used as an edge user device. Another aspect of creating an easy-to-use
health care system is to provide users with an acceptable level of visualization on their device. For example, the authors of
one application [37] talked to front-line health professionals and discovered that resources for pregnant women were often
lost, and in the cases involving multicultural women, interpreters were often limited, so their application was created
with plenty of information for these soon-to-be mothers. Some applications [4,38] take usability to a higher level by providing customizable applications for patients. Ensuring that information provided to patients over an application is clearly
understandable to nonprofessionals is another issue. The authors of another publication [81] use graphs and other visuals
to aid patients in understanding health data and provide a clear menu for navigation of an application.


**4.1.2** **Communication protocols**

Communication between a device and fog node is done with short-range communication protocols, such as IEEE 802.15.1
or 802.15.4. Often a sensor node will be connected to additional computing devices or cloud services using a wireless
802.11 protocol [82] that involves using a sensor node, mobile computing devices, and a cloud service. Many applications [48,50]

utilize IEEE 802.15.1 or Bluetooth as a protocol for communication between a medical device and a smartphone, where
computation is done. Once a small amount of computing is finished on the smart device, data are transferred to a doctor
or an additional server via a mobile communication service such as 4G or 5G.


**4.1.3** **Network**

Once information is gathered at the very edge of the network where the sensors exist, it travels toward the near end
and far end of the network to be stored or, in some cases, additionally processed. Using a fog node can give a health
care system greater computing power that smaller handheld devices might not be able to achieve. In an edge computing
architecture, data operations, such as classification or compression, are completed at the edge of the network. These edge
nodes are often small servers that allow for the fast processing of data that mobile devices cannot achieve. Edge or fog
nodes can be a multitude of devices, deployed at different distances between the Cloud and edge user device, depending
on the operating range. In previous literature, commercially available products such as Raspberry Pi, [12] Arduino, [15,83,84]

and field-programmable gate array (FPGA) [85] platforms served as edge gateways. These are popular solutions because of
low cost and simple programming. Other research studies use a graphics processing unit in cases where pictures are the
data input to be computed. [67] Other popular nodes are Telos Mote [59,77] and Intel Edison, [86] especially for cases involving


HARTMANN ET AL . **11 of 25**


**12 of 25** HARTMANN ET AL .


ambient sensing. Telos is a collection of sensing devices developed by the University of California Berkeley for wireless
sensor network research that utilizes WPAN/IEEE 802.15.4. [87] Intel Edison, [88] although now discontinued, it is similar to
the Telos mote, except that it is compatible with IEEE 802.11 and IEEE 802.15.1. Most of the papers surveyed have some
connection to the Cloud; however, the focus of these papers is to demonstrate that the majority of computing should be
done at the network edge to decrease the strain on the Cloud and to reduce latency. After computation is done at the edge
of the network, additional computation or storage might be necessary, which is why information is sent further away
from the user to the Cloud. The Cloud has a higher computing capacity than fog or edge nodes because it utilizes multiple
servers for parallel computing and further analysis. Additionally, the Cloud has data centers that allows for more data
storage that is sometimes needed for patient records. [89] Some research [90] also explores the relationship between fog and
cloud, which outlines a fog-cloud architecture for the balancing of node workloads for large event streams.


**4.2** **Data operations**


Current research in edge computing for health care focuses on measuring certain key performance indicators (KPIs) that
are important for the progression of health services, such as response time, energy efficiency, and bandwidth cost. Papers
tend to focus on optimizing the KPIs related to a particular section of the edge computing architecture, for instance,
either the edge device or fog node in a given system. The aim of this section is to provide a detailed overview of best
data operation techniques for a health care edge computing scenario. The six basic operations discussed are retrieval,
encryption, classification, authentication, data reduction, and prediction. Because security is a major focus for health care
because of sensitive personal data, the trade-off between low latency and high security within protocols is discussed.


**4.2.1** **Transmission and retrieval**

Data retrieval accounts for some latency in health care applications. Table 3 outlines related works on energy-efficient
and low-latency data transmission and retrieval. For example, [8] transferring data to a cloud service increases the latency
of the system by 2.71 seconds. Using a smartphone for distributed computing decreases the latency in transmission to
0.13 seconds versus 2.84 seconds using cloud-only architecture. Some techniques focus on using data selection to choose
which information gets sent to the server or Cloud for further computing. Another research [91] uses a Nash bargaining
approach for selecting anomalous data to be transferred to the Cloud for further storage. This approach outperforms the
traditional Cloud in terms of latency and power consumption. A similar approach, called HiCH, [71] shows that the HiCH
architecture has a lower data dissemination delay as compared to a baseline IoT system. Electrocardiography, or ECG, is a
common medical procedure in which the electrical activity of the heart is analyzed over a period of time. [96] Abnormalities
in this measurement can point to health conditions that normally go unnoticed, which makes it a popular test for edge
computing devices. In some cases, [92] ECG data are transferred to an Amazon cloud server for computing and the round-trip
time is compared for sending the same information to an edge gateway. As expected, the edge gateway transmission has
a much lower round-trip time as compared with the Cloud.


**4.2.2** **Encryption**

Some encryption techniques used on edge devices are more energy efficient than others. If a device has a lower energy
encryption scheme, a higher percentage of available energy is able to be utilized for computing. Table 4 summarizes
the different encryption schemes proposed for edge computing–based health care devices. One very popular encryption
technique on smart edge devices is elliptic-curve cryptography (ECC). As an example, [101] a key is generated using ECC on
the edge device and key agreement is performed using the Diffie-Hellman (DH) scheme. In another work, [8] the authors
show a way of efficiently measuring heart rate and blood pressure using smartphones and extend their work to include a
secure encryption mechanism. They choose ECC primarily because it requires a much lower key size, which is optimal
for a smartphone with relatively limited storage and computing resources. Another work [41] also uses the ECC form in
combination with bilinear pairing IBE to lower the bit cost for a 256-bit security level compared with an RSA form in a fog
architecture. Another source of encryption is hardware based, such as the lightweight KATAN ciphers on field FPGAs. [102]

Tang et al presented a framework called the privacy-preserving fog-assisted information sharing scheme (PFHD). [43] This
scheme has privacy preservation on both the fog and cloud layers. Their encryption scheme (PFHD) is compared with
traditional ciphertext policy attribute-based encryption (CP-ABE) in terms of cost. The storage cost and encryption time
of PFHD is lower because of ciphertext storage on the fog device. A proposed personal access policy method by Tang
et al is compared with CP-ABE and is found to have a lower energy consumption for the same number of attributes. [103] A
comparison [77] shows that, for the same level of security, RSA and Diffie-Hellman have a higher key size as opposed to ECC


HARTMANN ET AL . **13 of 25**


**TABLE 3** Related works on data transmission and retrieval


~~**Reference**~~ ~~**Technique**~~ ~~**Contribution**~~ ~~**Results**~~


Thiyagaraja et al [8] Smartphone computing Comparison of distributed Blood pressure analysis done fully
versus cloud computing on smartphone has lower latency
than cloud platform; data retrieval

from Cloud incurs time overhead

Azimi et al [71] Hierarchal fog-assisted Low-latency transmission HiCH architecture has lower latency
computing (HiCH) than the baseline IoT system
Roy et al [91] Critically-aware data Low-latency and energy- Compared with Cloud, CARE has
transmission (CARE) efficient transmission reduction of data dissemination delay
and power consumption
Hosseini et al [92] EEG data transmission Low-latency transmission Lower round trip time for edge
gateway compared with Amazon Cloud
Mahmud et al [93] Distributed fog computing Low-latency transmission Using fog node for computing reduces

data size and transmission time

compared with sending all raw data
Wang et al [94] Fault-tolerant transmission Low-latency transmission Fault-tolerant data transmission
~~increases reliability of medical fog~~

system
Pace et al [95] Distributed computing Low-latency transmission Reduced round trip and processing
time for edge-assisted computing


or symmetric encryption. Therefore, the authors use an ECC-based method over IEEE 802.15.4 standard for an indoor
monitoring application. Fully homomorphic encryption (FHE) is used by many works for its ability to analyze data in
an encrypted form. [97,104] In their large-scale medical smart cities architecture proposal, Sun et al [97] reduce the number of
ciphertexts sent back to a receiver, which is an energy-efficient revision to an existing scheme using FHE. Achieving an
efficient form of privacy is another security concern for health care systems. One such method is presented by Saha et al. [105]

Their identity manager framework protects data with low time complexity by using a one-point cryptographic exchange
between nodes. Recent research [98] into concealment of patient records has shown that enhanced value substitution (EVS)
can achieve a high level of privacy. One of the papers [41] surveyed provided a privacy protocol called Decoy Medical Big
Data (DMBD). In this method, decoy files are retrieved for every file, versus previous techniques that only have decoy
files when an attacker is present. A privacy management framework ensures anonymity of patient files by storing health
profiles at the user side of a fog node. Each Internet-of-Health-Things (IoHT) device is protected with a pseudonym to
reduce linkage to real health data for each patient. Furthermore, a clustering technique ensures privacy by a two-stage
concealment process that disfigures data structures in patient health data. A recently developed framework [99] provides
additional defense against quantum attacks, which have emerged from recent advances in quantum computing.


**4.2.3** **Authentication**

Authentication is another requirement for a secure health care computing system that is closely related to encryption, so
it has also been a focus for fog and edge computing technologies in health care. Table 5 provides a review on proposed
literature in secure and energy-efficient authentication protocols for edge-based health care systems. Authenticated key
agreement (AKA) proves to be a guarantor of privacy for health care applications, based on a study by Jia et al. [101] AKA
achieves perfect forward privacy and is immune to many different types of attacks, including offline dictionary, stolen
verifier, and replay. Another work [108] introduces a novel way of generating a message authentication code by calculating
values of interest from a patient's ECG signal and comparing the value to previously stored values. This saves the device
from having to generate a key and, instead, simply sends the patient data that are verified or rejected by the server based on
the data characteristics. Because fog computing has been a recent trend, a multitude of papers on fog node authentication
has been published. [41,42,51] One such paper [51] provides certificate revocation scheme for increased energy efficiency. It
outperforms two other schemes, namely, certificate revocation list (CRL), and online certificate status protocol (OCSP),
in terms of packet size reduction and communication overhead. Other fog node authentication schemes [106] deviate from
the quantitative cost analysis and instead provide attack immunity explanations. The node authentication in this work
is immune to attacks such as replay, user impersonation, and session key discloser attacks. Al Hamid et al use a mutual
authentication protocol so that each party (node) must authenticate the other to ensure security before any messages


**14 of 25** HARTMANN ET AL .


**TABLE 4** Related works on encryption


~~**Reference**~~ ~~**Technique**~~ ~~**Contribution**~~ ~~**Results**~~


Al Hamid et al [41] Bilinear pairing IBE Energy-efficient encryption For 256-bit security level, ECC
performs with lower bit cost than
Rivest-Shamir-Adleman (RSA)
Giri et al [42] Elliptic curve cryptography Low-latency encryption ECC has low time complexity but
(ECC) has higher communication cost
Tang et al [43] Privacy-preserving fog- Low-latency encryption Encryption time for PFHD is
assisted information lower than ciphertext policy
sharing scheme (PFHD) attribute-based encryption (CP-ABE)
Lin et al [44] Boneh-Franklin identity-based Energy-efficient encryption For 50 attributes, 11 MB of overhead
encryption (IBE) and 1000 s of time cost
Ghosh et al [77] Modified elliptic curve Energy-efficient encryption Marginal amount of overhead
cryptography (MECC)
Sun et al [97] Fully homomorphic Energy-efficient and low- Their scheme has lower implementation
~~encryption scheme (FHE)~~ ~~latency encryption~~ ~~time than a comparable scheme with~~
the same security parameter
Elmisery et al [98] Enhanced value substitution High level of concealment Trade-off between privacy level and
(EVS) of patient records accuracy for higher orders of EVS
~~Aujla et al~~ [99] ~~Lattice-based cryptosystem~~ ~~High-level security~~ ~~Effective against quantum attacks~~
Elmisery et al [100] Ciphertext policy attribute- CP-ABE performance Trade-off between the number of fog nodes
based encryption (CP-ABE) Evaluation and key generation times


**TABLE 5** Related works on authentication


~~**Reference**~~ ~~**Technique**~~ ~~**Contribution**~~ ~~**Results**~~


Al Hamid et al [41] Decoy Medical Big Energy-efficient Their scheme has lowest computational
Data (DMBD) mutual node authentication cost compared with other schemes
authentication protocol
Giri et al [42] SecHealth Secure SecHealth is able to protect against
authentication phase authentication extraction of key and replay attacks
Alrawais et al [51] Certificate revocation Energy-efficient fog Their scheme has lower packet sizes

scheme node authentication than two other schemes: certificate

revocation list (CRL) and online
certificate status protocol (OCSP)
Jia et al [101] Authenticated key Secure fog node Perfect forward privacy is guaranteed
agreement (AKA) scheme authentication with the AKA scheme and is immune to
offline dictionary attack, stolen-verifier attack,
man in the middle attack, and replay attack
Amin et al [106] Distributed cloud Energy-efficient Their scheme is immune to replay attack,
environment authentication node authentication impersonation attack, and session
scheme key discloser attack
Zhou et al [107] Attribute-based designated Energy-efficient Low communication cost and storage

verifier scheme authentication scheme overhead for their method


are sent via a mutual authentication key generated randomly. [41] A very similar authentication is used by the proposed
SecHealth architecture [42] where a key is determined as equal and accepted by both parties or not equal, and is rejected.


**4.2.4** **Classification and prediction**

Classification of raw data collected by health sensors is normally completed using simple or advanced algorithms, depending on the computing power of the device, and is a very common research theme in health care–related computing. Table 6
summarizes techniques used to classify or predict different health care information types and their results. Activity-based
recognition is the most popular research related to classification in health care edge computing because robust techniques
are needed for devices that have lower storage and computing capabilities. Low energy fall detection algorithms, for
example, can be deployed on a smartphone device. In Bhargava and Ivanov's work, [12] fall detection algorithms are run both
on a smartphone initially and, then, on a back-end module connected to a cloud server. Different works in literature have


HARTMANN ET AL . **15 of 25**


**16 of 25** HARTMANN ET AL .


**TABLE 7** Related works on data reduction


~~**Reference**~~ ~~**Technique**~~ ~~**Information type**~~ ~~**Contribution**~~ ~~**Results**~~


Bhargave and Ivanov [12] Iterative edge Activity state Low-latency and Less than 0.5 second latency
mining + ClassAct accurate event for ClassAct + Bare
reduction Necessities (BN) algorithm
Gaura et al [59] Iterative edge Temperature Raw data and L-SIP performs with
mining-L-SIP packet reduction 95.5% packet reduction
Dubey et al [69] Dynamic time ECG Low-latency DTW reduces ECG data
warping (DTW) data reduction sent to cloud by 98%
Basu et al [114] Inexact computing ECG Energy-efficient Using inexact computing and
~~+ morphological~~ ~~data reduction~~ ~~filtering reduces data processing~~
filtering compared with zero-error computing


tried to improve the existing classification/prediction accuracy for edge-based health care device algorithms. One-class
support vector machine (SVM) with Gaussian Kernel's accuracy is assessed to be up to 75% in classifying visiting events
in an elderly person's home when room sensors in combination with a wearable Fitbit device is used as a data source. [56]

Other works have compared several standard machine learning (ML) techniques to determine the most energy-efficient
or low-latency classification method. For example, Bhatia and Sood [109] compare three types of ML techniques, namely,
Bayesian belief network (BBN), SVM, and K-nearest neighbors (KNN) on a data set of breath rate and humidity level.
The Bayesian belief network attained the highest accuracy compared to SVM and KNN. However, this work does not provide any quantitative analysis of the energy efficiency of these approaches, which is an oversight of much of the research
surveyed. Artificial neural networks (ANNs) have exploded recently in classification because they have shown to accumulate a lower classification error than other techniques, such as linear regression and decision trees. [68] Others [92] have
used a neural network, specifically convolutional neural network (CNN), to classify EEG rhythms with low latency at an
edge gateway. Increasing the number of attributes can also make for a more useful program. In an early work, [78] a Weka
AnswerTree correctly classified 96% of 17 different heart rhythm types, which is the highest number of heart rhythm types
at the time of publication.
A small portion of recent work in edge computing for health care is prediction algorithms for different data sets such
as images of daily activity. The goal of Castro et al, [67] for example, is the prediction of daily activities based on the input of
annotated egocentric images taken using a smartphone worn around the neck. The authors use a CNN combined with a
random decision forest (RDF) to predict activities in 19 classes. For individual classes, some ML techniques scored slightly
higher than the chosen CNN technique. For reading and socializing classes, KNN had a higher accuracy in prediction
than the CNN combined with RDF. A similar activity prediction method [112] uses a Bayesian network to predict the next
daily activity of participants. The input in this study is sensor information from five to six rooms of the home over 4 to 6
months. The Bayesian network correctly classifies about 60% of 11 activity classes. This result is compared to SVM, naïve
Bayes (NB), and multilayer perceptron (MLP) classification ability, and the Bayesian network outperforms all of these in
terms of accuracy. A recent work by Sood et al uses ML techniques with patient information to predict and model the
stages of hypertension in adults. [113] Using an ANN, the authors were able to obtain a lower classification time than KNN

and MLP.

Another issue is predicting future network traffic to optimize data rates and routing decisions for a health care system.
Muhammed et al designed and tested a deep learning network traffic analysis and prediction (DLNTAP) component that
can aid this optimization. [47] Deep learning network traffic analysis and prediction relies on recurrent neural networks
distributed across a cloudlet layer.


**4.2.5** **Edge mining and data reduction**

To cater to the exponential data storage and processing requirements at the Cloud, _edge mining_ is leveraged on the edge
computing devices to decrease the amount of data transmitted to a Cloud service. The existing works that include this
approach to data reduction are discussed in Table 7. Based on the definition, edge mining is “processing sensory data near
or at the point at which it is sensed, in order to convert it from a raw signal to contextually relevant information.” [59]

Edge mining focuses on saving packets rather than individual bits of information. The General Spanish Inquisition Protocol (G-SIP) senses, filters, detects, and conditionally transmits events through the network. One setup [69] uses a GNU zip
application on a fog computer to compress and decompress data to be sent. Reducing and compressing data sent across
the network can account for a major part of energy-efficient systems. Bhargava and Ivanov [12] used a combined ClassAct


HARTMANN ET AL . **17 of 25**


and Bare Necessities edge mining algorithm to classify anomalous wandering activity in adults with Alzheimer's disease. They were able to classify walking and standing events with more than 97.9% accuracy and low latency. According
to the authors, this approach is favored over Linear SIP (L-SIP) because the raw signal does not need to be completely
constructed. Althebyan et al [9] outlined a detailed architecture for data reduction when using MEC servers as a computing resource. In this proposed system, patient sensors collect data such as temperature, blood glucose, and activity, and
transmits it to cloudlets in the vicinity. The cloudlet sends only the abnormal values associated with a patient to the MEC
servers and immediately wipes its memory to conserve patient privacy. The MEC system and attached decision support
system therefore only has to process and give feedback for the abnormal values instead of analyzing a bulk of normal values. A reduction technique that lowers the computing complexity, called inexact computing, is used in conjunction with
morphological filtering to reduce data processing for ECG data compared with zero-error computing. [114] Data reduction
is also needed for the diagnosis of medical images, which often contain too high a resolution to be sent for real-time analysis. A solution proposed for this problem is compressed cellular neural networks, [115] which are superior to CNN in cases
involving image processing tasks on an edge device. The authors investigate edge segmented images on an FPGA, which
can be used as an edge device.


**5** **FUTURE RESEARCH CHALLENGES**


To allow the future 5G network paradigm to support the edge computing–based health care systems and truly realize
benefits to the community, several research challenges that serve as a hindrance must be overcome.


**5.1** **Large-scale health care**


Most of the edge computing solutions for health care are tested in small-scale environments. One paper by Althebyan et al [9]

proposes architectures that may work well in large-scale health care scenarios. The proposed system has an average delay
of about half a second and about 0.003 kWH of power consumption for 150 000 users using 50 cloudlets. This accounts
for a large number of users and considers a decision-making model that could help public health workers notice trends
in disease spread. Similar prototype systems [86,116] simulate a medical service that can handle a large number of fog nodes.
The system modeled by Borthakur et al [86] contains up to 25 fog nodes and 1000 users in each of the 10 community service
nodes, whereas Kafhali and Salah's system can handle up to 25 fog nodes. However, even though both of these studies
use a large number of users, they still do not compare to the actual needs of a large medical community. A health care
system will need to accommodate a huge number of patients being treated in a hospital. The number of staffed beds in
registered hospitals in the United States was 894 574 in 2006. The hospital admission for same year stood at 35 158 934.
These numbers do not include smaller specialized hospitals such as gynecology, ENT, and rehabilitation hospitals. [117]

Edge-enabled health care systems will help reduce the glaring disparity between the existing infrastructure and hospital
requirements for simultaneous record storage and patient monitoring.


**5.2** **Big data management**


A large-scale health care system combined with real-time data acquisition guarantees that a large amount of data needs
to be analyzed and secured. This issue is partially addressed in edge mining techniques, which significantly reduces the
amount of data sent to cloud services; however, further reduction is needed for long-term and continuous data collection
from medical sensors. Often, this data does not necessarily need to be reduced, but analyzed in bulk quantities, sometimes
as large as exobytes. [118] This means that new analysis techniques that rely on data features must be developed.


**5.3** **Patient information privacy**


While edge-enabled health care devices enable better quality of life for patients and open revenue avenues for health
care providers and 5G network operators, there are considerable concerns related to patient information privacy that will
exaggerate with large-scale deployment. Currently, existing HIPAA laws are not sufficiently established to be applicable
on edge-enabled health care monitoring systems. As several stakeholders such as research organizations and insurance
companies view patient information as a valuable asset, any data breach will be accompanied by legal implications for
both the health provider as well as the network operator. [52] To complicate matters, these laws and restrictions on patient
data storage vary on country and region. [119] For example, Italy and Germany have no such restrictions. Current patient
information privacy protocols focus on safeguarding personal details, such as name, address, and social security number.


**18 of 25** HARTMANN ET AL .


In their work on ensuring health care privacy, Cavoukian et al reveal that “any information, if linked to an identifiable
individual, can become personal in nature, be it biographical, biological, genealogical, historical, transactional, locational,
relational, computational, vocational, or reputational.” [120] Additionally, as patients acquire and own their own medical
data through IoT devices, methods of patient permission-based authorization are needed. One such method is described
in a blockchain-based MEC framework and is immune to unauthorized access and single point of failure. [121] In light of
the stated facts, sophisticated privacy and anonymization structures are prerequisites for large-scale health care systems.
Computational complex cryptographic techniques jeopardize computation efficiency, but anonymization may also have
risk of breach or theft. [122] The distribution of the workload between sensor nodes and edge computing platforms without
any compromise on privacy and security also remains an investigable challenge.


**5.4** **Integrated AI-5G for MEC-enabled health care**


Current network deployments do not have the capabilities or capacity to handle large-scale distributed sensor-based
medical monitoring and reporting. Converging telecommunications and IT services from the centralized cloud platform
to the edge is essential but dependent on success of multiple enabling technologies. One of the key enablers is virtualization techniques including virtual machines (VMs) and containers. While VMs provide its users a fully functional
machine, regardless of the underlying hardware architecture, container environments such as Docker facilitate edge
computing devices by offering light weight virtualization solutions at user devices. [123] Similarly, network function virtualization (NFV) decouples network functions and services from proprietary hardware, allowing colocation of multiple
service instances over the same VM and consequentially saving in the operator's capital and operational expenditures. In
an MEC-based health care environment, NFV provides the operator the ability to transfer system processes from one edge
platform to another when required, for instance, when there is congestion due to flash crowd events. [124] Another crucial
enabling technology is software-defined networks (SDNs). The main principal behind SDN is the decoupling of control
and data plane, and introduction of a logical centralized control through which multiple virtual network instances can
be initiated and offered via edge to the users. Coordination of dynamic provisioning of distributed services at the network edge is a challenge with existing network architectures. Software-defined networks are expected to play a key role in
providing network connectivity and service management across heterogenous MEC platforms. [125] In addition to this, network slicing allows partitioning of one network into multiple instances, each optimized for a particular application/use
case. [126,127] For instance, we may have different 5G network slices for mobile broadband, automotive communication,
and massive IoT. [30] Because enhanced mobile broadband in 5G requires high capacity, several other related technologies
deployed in the RAN would enable shorter transmission time interval (TTI), pipelined packet processing, efficient radio
resource control (RRC), and support of larger bandwidth. Some of these supporting technologies include user-centric
architectures, [128,129] massive MIMO (mMIMO), [130] and transmission in millimeter wave (mmWave) spectrum. [131-133]

While 5G deployment is a key enabler to large-scale MEC-based health care infrastructure deployment, integration of
artificial intelligence (AI) is essential to provide the most appropriate and timely services to the users. Artificial intelligence will leverage many factors, such as user mobility patterns, device usage patterns, patients' vital monitoring records,
and existing medical conditions to provide timely diagnosis of health problems. Recent breakthroughs in ML, and in particular deep learning, have enabled advancements in several areas from face recognition, [134] to medical diagnosis, [135] and
natural language processing. [136] However, they involve complex processing of huge data sets in centralized and remote
data centers and require massive amount of storage and computing power. As the entire premise behind shifting processing at the edge hinges on ultrareliable and low-latency communication (URLLC), it is imperative that distributed,
low-latency, and reliable edge ML models are trained on local data. Edge ML provides dual benefits of low cost and reduced
latency, which is important for mission-critical IoT sensor devices on patients. An AI-integrated 5G infrastructure for a
distributed health care system may include any combination of the three major ML categories, ie, supervised learning,
unsupervised learning, and reinforcement learning. More details about these techniques in relevance with edge platforms
can be found in a recent survey. [137] When it comes to neural networks, there are some architectures that are more suited
for MEC deployment. These include (i) auto encoders (AEs) and (ii) generative adversarial networks (GANs). An AE is
a stack of two feed-forward neural networks. The first phase called encoding involves compressing the original data into
a short code representation, whereas in the second phase the compressed representation is decompressed in the same
dimension space as the original input. [138] Auto encoders learn distinct features of the data set, which are vital for anomaly
detection, or from the perspective of health care MEC, for diagnosis of rare occurring diseases. To overcome the issue of
nonavailability of huge data sets for localized learning in edge ML, GANs generate new data samples given by the estimated distribution of the input data samples. This is done from two NNs, a generator that produces fake data samples, and


HARTMANN ET AL . **19 of 25**


a discriminator that tries to identify the fake data samples created by the generator from the data set. The training reaches
a Nash equilibrium when the discriminator is unable to distinguish between real and fake data points within the data set.
The AI implementation at the edge can be implemented using a helper-device (h-d) split, where each device individually
builds a learning model from the local data and then transfers the local model to a helper that aggregates all the models
uploaded from multiple devices. [139,140] In case a local model is exceeding a device's memory constraints, the model can be
split and distributed between multiple devices. The intermediate model, in this case, will be transferred between devices
during forward and backward training operations. [141]

Similar to its application in self-organizing network–enabled 5G wireless networks, [142,143] the use of artificial intelligence in health care systems is common in literature, as outlined in the previous section on classification and prediction.
Artificial intelligence can take in several inputs such as patient variables (age, gender, medical conditions) and use these
to give more insights on abnormal values for classification, as doctors do when diagnosing a patient. This ensures a
context-aware health system, which is important for personalized results. [16] Artificial intelligence techniques in literature
have shown to be more useful than simple threshold-based methods. One of these described a task involving the diagnosis
of lung cancer in which IBM Watson achieved a higher precision in diagnosis than the average hospital. [14] Similarly, other
works for smart health care using edge computing has demonstrated higher accuracy for a voice disorder assessment [144]

and high prediction of pain emotion detection [145] to allow the caregivers to proactively attend to patients' needs. Despite all
the research and IoT device advancements, there is still much work to be done in improving the energy efficiency aspect
of highly complex AI methods. In particular, the trade-off between performance and data computational efficiency must
be proactively managed. Researchers should focus on developing low-latency decentralized training models on the edge
devices that can use diverse input data from health sensors (voice, gait, etc) and yield accurate individualized inferences.
Additionally, many social concerns about the use of artificial intelligence, especially involving health care decisions, must
be addressed.


**6** **CONCLUSION**


Edge computing is an interesting domain of the future cellular networks that aims to support multitude of IoT devices
through low-latency processing. From the multitude of use cases, our focus in this survey paper was its application in
health care systems. Through this work, we attempted to fill the gap in current health care surveys, which tend to focus
on architecture and application types as opposed to maximum QoS for data operations. Moreover, we have presented the
associated architecture, data operations, and the consumer perspective as detailed in the reviewed studies. We have also
surveyed the studies from the perspective of qualifiers of edge computing that include cost, latency, security, location
awareness, and energy efficiency. Based on our extensive literature review, we recommend further research to address the
challenges related to large data volume, information security, compatibility with ultrareliable low-latency communication, and AI complexity-accuracy trade-offs. It is difficult to directly compare much of the research because experiments
are done on a variety of platforms and with different data sets. However, even with these limitations, detailed comparative
analysis of each data operation presented in this paper can help researchers/health professionals choose the best authentication, data reduction, encryption, classification, or prediction method for a particular edge computing deployment use
case in a health care setting.


**ACKNOWLEDGMENT**


This material is based upon work supported by the National Science Foundation under grants 1619346, 1559483, 1718956,
and 1730650. For more details about these projects, please visit www.ai4networks.com.


**ORCID**


_Umair Sajid Hashmi_ [https://orcid.org/0000-0001-8704-7132](https://orcid.org/0000-0001-8704-7132)


**REFERENCES**


1. Liu L, Yang Y, Zhao W, Du Z. Semi-automatic remote medicine monitoring system of miners. In: Adjunct Proceedings of the 2015 ACM
International Joint Conference on Pervasive and Ubiquitous Computing and Proceedings of the 2015 ACM International Symposium on
Wearable Computers (UbiComp/ISWC); 2015; Osaka, Japan.


**20 of 25** HARTMANN ET AL .


2. Kumar K, Lu YH. Cloud computing for mobile users: can offloading computation save energy? _Computer_ [. 2010;43(4):51-56. https://doi.](https://doi.org/10.1109/MC.2010.98)
[org/10.1109/MC.2010.98](https://doi.org/10.1109/MC.2010.98)
3. Bonomi F, Milito R, Zhu J, Addepalli S. Fog computing and its role in the internet of things. In: Proceedings of the First Edition of the
MCC Workshop on Mobile Cloud Computing (MCC); 2012; Helsinki, Finland.
4. Maitra A, Kuntagod N. A novel mobile application to assist maternal health workers in rural India. Paper presented at: 2013 5th
International Workshop on Software Engineering in Health Care (SEHC); 2013; San Francisco, CA.
5. Yi S, Hao Z, Zhang Q, Zhang Q, Shi W, Li Q. LAVEA: Latency-aware video analytics on edge computing platform. In: Proceedings of the
Second ACM/IEEE Symposium on Edge Computing (SEC); 2017; San Jose, CA.
6. Jackson KR, Ramakrishnan L, Muriki K, et al. Performance analysis of high performance computing applications on the Amazon web
services cloud. Paper presented at: 2010 IEEE Second International Conference on Cloud Computing Technology and Science; 2010;
Indianapolis, IN.
7. Bhunia SS. Sensor-cloud: Enabling remote health-care services. In: Proceedings of the 2015 on MobiSys PhD Forum (PhDForum); 2015;
Florence, Italy.
8. Thiyagaraja SR, Dantu R, Shrestha PL, Thompson MA, Smith C. Optimized and secured transmission and retrieval of vital signs from
remote devices. In: Proceedings of the Second IEEE/ACM International Conference on Connected Health: Applications, Systems and
Engineering Technologies (CHASE); 2017; Philadelphia, PA.
9. Althebyan Q, Yaseen Q, Jararweh Y, Al-Ayyoub M. Cloud support for large scale e-healthcare systems. _Ann Telecommun_ .
2016;71(9-10):503-515.
10. Miettinen AP, Nurminen JK. Energy efficiency of mobile clients in cloud computing. In: Proceedings of the 2nd USENIX Conference on
Hot Topics in Cloud Computing (HotCloud); 2010; Boston, MA.
11. Cao Y, Hou P, Brown D, Wang J, Chen S. Distributed analytics and edge intelligence: Pervasive health monitoring at the era of fog
computing. In: Proceedings of the 2015 Workshop on Mobile Big Data (Mobidata); 2015; Hangzhou, China.
12. Bhargava K, Ivanov S. A fog computing approach for localization in WSN. Paper presented at: 2017 IEEE 28th Annual International
Symposium on Personal, Indoor, and Mobile Radio Communications (PIMRC); 2017; Montreal, Canada.
13. Yoon J. Leveraging sensor data content to assure sensor device trustworthiness in mobile edge computing. Paper presented at: 2017
Second International Conference on Fog and Mobile Edge Computing (FMEC); 2017; Valencia, Spain.
14. Chung K, Park RC. Cloud based u-healthcare network with QoS guarantee for mobile health service. _Cluster Computing_ [. 2017. https://](https://doi.org/10.1007/s10586-017-1120-0)
[doi.org/10.1007/s10586-017-1120-0](https://doi.org/10.1007/s10586-017-1120-0)
15. Bhunia SS, Dhar SK, Mukherjee N. iHealth: A fuzzy approach for provisioning intelligent health-care system in smart city. Paper presented at: 2014 IEEE 10th International Conference on Wireless and Mobile Computing, Networking and Communications (WiMob);
2014; Larnaca, Cyprus.
16. Varshney U. Pervasive healthcare and wireless health monitoring. _Mob Netw Appl_ [. 2007;12(2-3):113-127. https://doi.org/10.1007/s11036-](https://doi.org/10.1007/s11036-007-0017-1)

[007-0017-1](https://doi.org/10.1007/s11036-007-0017-1)

17. Postolache O, Girão PS, Postolache G. Pervasive sensing and m-health: vital signs and daily activity monitoring. In: _Pervasive and_
_Mobile Sensing and Computing for Healthcare: Technological and Social Issues_ . Berlin, Germany: Springer-Verlag Berlin Heidelberg;

2013:1-49.

18. Aun NFM, Soh PJ, Al-Hadi AA, Jamlos MF, Vandenbosch GAE, Schreurs D. Revolutionizing wearables for 5G: 5G technologies: recent
developments and future perspectives for wearable devices and antennas. _IEEE Microw Mag_ [. 2017;18(3):108-124. https://doi.org/10.1109/](https://doi.org/10.1109/MMM.2017.2664019)

[MMM.2017.2664019](https://doi.org/10.1109/MMM.2017.2664019)

19. Elayan H, Shubair RM, Kiourti A. Wireless sensors for medical applications: Current status and future challenges. Paper presented at:
2017 11th European Conference on Antennas and Propagation (EUCAP); 2017; Paris, France.
20. Thakar AT, Pandya S. Survey of IoT enables healthcare devices. Paper presented at: 2017 International Conference on Computing
Methodologies and Communication (ICCMC); 2017; Erode, India.
21. Kumar N. IoT architecture and system design for healthcare systems. Paper presented at: 2017 International Conference on Smart
Technologies for Smart Nation (SmartTechCon); 2017; Bangalore, India.
22. AbdElnapi NMM, Omran NF, Ali AA, Omara FA. A survey of internet of things technologies and projects for healthcare
services. Paper presented at: 2018 International Conference on Innovative Trends in Computer Engineering (ITCE); 2018; Aswan,

Egypt.
23. Baker SB, Xiang W, Atkinson I. Internet of things for smart healthcare: technologies, challenges, and opportunities. _IEEE Access_ .
[2017;5:26521-26544. https://doi.org/10.1109/ACCESS.2017.2775180](https://doi.org/10.1109/ACCESS.2017.2775180)
24. de Mattos WD, Gondim PRL. M-health solutions using 5G networks and M2 M communications. _IT Professional_ . 2016;18(3):24-29.
[https://doi.org/10.1109/MITP.2016.52](https://doi.org/10.1109/MITP.2016.52)
25. Mahmoud MME, Rodrigues JJPC, Ahmed SH, et al. Enabling technologies on cloud of things for smart healthcare. _IEEE Access_ .
[2018;6:31950-31967. https://doi.org/10.1109/ACCESS.2018.2845399](https://doi.org/10.1109/ACCESS.2018.2845399)
26. Abbas N, Zhang Y, Taherkordi A, Skeie T. Mobile edge computing: a survey. _IEEE Internet Things J_ [. 2018;5(1):450-465. https://doi.org/](https://doi.org/10.1109/JIOT.2017.2750180)

[10.1109/JIOT.2017.2750180](https://doi.org/10.1109/JIOT.2017.2750180)

27. Wang S, Zhang X, Zhang Y, Wang L, Yang J, Wang W. A survey on mobile edge networks: convergence of computing, caching and
communications. _IEEE Access_ [. 2017;5:6757-6779. https://doi.org/10.1109/ACCESS.2017.2685434](https://doi.org/10.1109/ACCESS.2017.2685434)
28. Yu Y. Mobile edge computing towards 5G: vision, recent progress, and open challenges. _China Communications_ . 2016;13(suppl 2):89-99.
[https://doi.org/10.1109/CC.2016.7833463](https://doi.org/10.1109/CC.2016.7833463)


HARTMANN ET AL . **21 of 25**


29. Mao Y, You C, Zhang J, Huang K, Letaief KB. A survey on mobile edge computing: the communication perspective. _IEEE Commun Surv_
_Tutor_ [. 2017;19(4):2322-2358. https://doi.org/10.1109/COMST.2017.2745201](https://doi.org/10.1109/COMST.2017.2745201)
30. Taleb T, Samdanis K, Mada B, Flinck H, Dutta S, Sabella D. On multi-access edge computing: a survey of the emerging 5G network
edge cloud architecture and orchestration. _IEEE Commun Surv Tutor_ [. 2017;19(3):1657-1681. https://doi.org/10.1109/COMST.2017.](https://doi.org/10.1109/COMST.2017.2705720)

[2705720](https://doi.org/10.1109/COMST.2017.2705720)

31. Yu W, Liang F, He X, et al. A survey on the edge computing for the Internet of Things. _IEEE Access_ [. 2017;6:6900-6919. https://doi.org/](https://doi.org/10.1109/ACCESS.2017.2778504)

[10.1109/ACCESS.2017.2778504](https://doi.org/10.1109/ACCESS.2017.2778504)

32. Vallati C, Virdis A, Mingozzi E, Stea G. Mobile-edge computing come home connecting things in future smart homes using LTE
device-to-device communications. _IEEE Consumer Electron Mag_ [. 2016;5(4):77-83. https://doi.org/10.1109/MCE.2016.2590100](https://doi.org/10.1109/MCE.2016.2590100)
33. Shi W, Cao J, Zhang Q, Li Y, Xu L. Edge computing: vision and challenges. _IEEE Internet Things J_ [. 2016;3(5):637-646. https://doi.org/10.](https://doi.org/10.1109/JIOT.2016.2579198)

[1109/JIOT.2016.2579198](https://doi.org/10.1109/JIOT.2016.2579198)

34. Rauf A, Shaikh RA, Shah A. Security and privacy for IoT and fog computing paradigm. Paper presented at: 2018 15th Learning and
Technology Conference (L&T); 2018; Jeddah, Saudi Arabia.
35. Salman O, Elhajj I, Kayssi A, Chehab A. Edge computing enabling the Internet of Things. Paper presented at: 2015 IEEE 2nd World
Forum on Internet of Things (WF-IoT); 2015; Milan, Italy.
36. Mouradian C, Naboulsi D, Yangui S, Glitho RH, Morrow MJ, Polakos PA. A comprehensive survey on fog computing: state-of-the-art and
research challenges. _IEEE Commun Surv Tutor_ [. 2018;20(1):416-464. https://doi.org/10.1109/COMST.2017.2771153](https://doi.org/10.1109/COMST.2017.2771153)
37. Smith W, Wadley G, Daly O, et al. Designing an app for pregnancy care for a culturally and linguistically diverse community. In:
Proceedings of the 29th Australian Conference on Computer-Human Interaction (OZCHI); 2017; Brisbane, Australia.
38. Jacobs M. Designing personalized technology to augment patient-centered care. In: Adjunct Proceedings of the 2015 ACM International
Joint Conference on Pervasive and Ubiquitous Computing and Proceedings of the 2015 ACM International Symposium on Wearable
Computers (UbiComp/ISWC); 2015; Osaka, Japan.
39. Thiyagaraja SR, Vempati J, Dantu R, Sarma T, Dantu S. Smart phone monitoring of second heart sound split. Paper presented at: 2014
36th Annual International Conference of the IEEE Engineering in Medicine and Biology Society; 2014; Chicago, IL.
40. Chandrasekaran V, Dantu R, Jonnada S, Thiyagaraja S, Subbu KP. Cuffless differential blood pressure estimation using smart phones.
_IEEE Trans Biomed Eng_ [. 2013;60(4):1080-1089. https://doi.org/10.1109/TBME.2012.2211078](https://doi.org/10.1109/TBME.2012.2211078)
41. Al Hamid HA, Rahman SMM, Hossain MS, Almogren A, Alamri A. A security model for preserving the privacy of medical big data in
a healthcare cloud using a fog computing facility with pairing-based cryptography. _IEEE Access_ [. 2017;5:22313-22328. https://doi.org/10.](https://doi.org/10.1109/ACCESS.2017.2757844)

[1109/ACCESS.2017.2757844](https://doi.org/10.1109/ACCESS.2017.2757844)

42. Giri D, Obaidat MS, Maitra T. SecHealth: An efficient fog based sender initiated secure data transmission of healthcare sensors for
e-medical system. Paper presented at: 2017 IEEE Global Communications Conference (GLOBECOM); 2017; Singapore.
43. Tang W, Zhang K, Ren J, Zhang Y, Shen X. Lightweight and privacy-preserving fog-assisted information sharing scheme for health big
data. Paper presented at: 2017 IEEE Global Communications Conference (GLOBECOM); 2017; Singapore.
44. Lin H, Shao J, Zhang C, Fang Y. CAM: cloud-assisted privacy preserving mobile health monitoring. _IEEE Trans Inf Forensics Secur_ .
[2013;8(6):985-997. https://doi.org/10.1109/TIFS.2013.2255593](https://doi.org/10.1109/TIFS.2013.2255593)
45. Soldani D, Fadini F, Rasanen H, et al. 5G mobile systems for healthcare. Paper presented at: 2017 IEEE 85th Vehicular Technology
Conference (VTC Spring); 2017; Sydney, Australia.
46. Financial Times. Artificial intelligence and robotics.
47. Muhammed T, Mehmood R, Albeshri A, Katib I. UbeHealth: a personalized ubiquitous cloud and edge-enabled networked healthcare
system for smart cities. _IEEE Access_ [. 2018;6:32258-32285. https://doi.org/10.1109/ACCESS.2018.2846609](https://doi.org/10.1109/ACCESS.2018.2846609)
48. Lv Z, Xia F, Wu G, Yao L, Chen Z. iCare: A mobile health monitoring system for the elderly. Paper presented at: 2010 IEEE/ACM
Int'l Conference on Green Computing and Communications & Int'l Conference on Cyber, Physical and Social Computing; 2010;
Hangzhou, China.
49. Garibaldi-Beltrán JA, Vazquez-Briseno M. Personal mobile health systems for supporting patients with chronic diseases. Paper presented
at: 2012 IEEE Ninth Electronics, Robotics and Automotive Mechanics Conference; 2012; Cuernavaca, Mexico.

50. Wu W, Cao J, Zheng Y, Zheng Y. WAITER: A wearable personal healthcare and emergency aid system. Paper presented at: 2008 Sixth
Annual IEEE International Conference on Pervasive Computing and Communications (PerCom); 2008; Hong Kong.
51. Alrawais A, Alhothaily A, Hu C, Cheng X. Fog computing for the Internet of Things: security and privacy issues. _IEEE Internet Comput_ .
[2017;21(2):34-42. https://doi.org/10.1109/MIC.2017.37](https://doi.org/10.1109/MIC.2017.37)
52. HHS.gov. HIPAA for individuals. 2017.
53. Maddumabandara A, Leung H, Liu M. Experimental evaluation of indoor localization using wireless sensor networks. _IEEE Sensors J_ .
[2015;15(9):5228-5237. https://doi.org/10.1109/JSEN.2015.2438193](https://doi.org/10.1109/JSEN.2015.2438193)
54. Khin OO, Ta QM, Cheah CC. Development of a wireless sensor network for human fall detection. Paper presented at: 2017 IEEE
International Conference on Real-time Computing and Robotics (RCAR); 2017; Okinawa, Japan.
55. Jamthe A, Chakraborty S, Ghosh SK, Agrawal DP. An implementation of wireless sensor network in monitoring of Parkinson's patients
using received signal strength indicator. Paper presented at: 2013 IEEE International Conference on Distributed Computing in Sensor
Systems; 2013; Cambridge, MA.
56. Hu R, Pham H, Buluschek P, Gatica-Perez D. Elderly people living alone: Detecting home visits with ambient and wearable sensing.
In: Proceedings of the 2nd International Workshop on Multimedia for Personal Health and Health Care (MMHealth); 2017; Mountain

View, CA.


**22 of 25** HARTMANN ET AL .


57. Aicha AN, Englebienne G, Kröse B. Modeling visit behaviour in smart homes using unsupervised learning. In: Proceedings of
the 2014 ACM International Joint Conference on Pervasive and Ubiquitous Computing: Adjunct Publication (UbiComp); 2014;
Seattle, WA.

58. Dasios A, Gavalas D, Pantziou G, Konstantopoulos C. Wireless sensor network deployment for remote elderly care monitoring.
In: Proceedings of the 8th ACM International Conference on PErvasive Technologies Related to Assistive Environments (PETRA); 2015;
Corfu, Greece.

59. Gaura EI, Brusey J, Allen M, Wilkins R, Goldsmith D, Rednic R. Edge mining the Internet of Things. _IEEE Sensors J_ .
[2013;13(10):3816-3825. https://doi.org/10.1109/JSEN.2013.2266895](https://doi.org/10.1109/JSEN.2013.2266895)
60. Wang H, Gong J, Zhuang Y, Shen H, Lach J. HealthEdge: Task scheduling for edge computing with health emergency and human
behavior consideration in smart homes. Paper presented at: 2017 IEEE International Conference on Big Data (Big Data); 2017;

Boston, MA.

61. Al-khafajiy M, Webster L, Baker T, Waraich A. Towards fog driven IoT healthcare: Challenges and framework of fog computing
in healthcare. In: Proceedings of the 2nd International Conference on Future Networks and Distributed Systems (ICFNDS); 2018;
Amman, Jordan.

62. Dey S, Mukherjee A, Paul HS, Pal A. Challenges of using edge devices in IoT computation grids. Paper presented at: 2013 International
Conference on Parallel and Distributed Systems; 2013; Seoul, South Korea.
63. Wen Z, Yang R, Garraghan P, Lin T, Xu J, Rovatsos M. Fog orchestration for Internet of Things services. _IEEE Internet Comput_ .
[2017;21(2):16-24. https://doi.org/10.1109/MIC.2017.36](https://doi.org/10.1109/MIC.2017.36)
64. Sahni Y, Cao J, Zhang S, Yang L. Edge mesh: a new paradigm to enable distributed intelligence in Internet of Things. _IEEE Access_ .
[2017;5:16441-16458. https://doi.org/10.1109/ACCESS.2017.2739804](https://doi.org/10.1109/ACCESS.2017.2739804)
65. Li X, Huang X, Li C, Yu R, Shu L. EdgeCare: leveraging edge computing for collaborative data management in mobile healthcare systems.
_IEEE Access_ [. 2019;7:22011-22025. https://doi.org/10.1109/ACCESS.2019.2898265](https://doi.org/10.1109/ACCESS.2019.2898265)
66. Baktir AC, Tunca C, Ozgovde A, Salur G, Ersoy C. SDN-based multi-tier computing and communication architecture for pervasive
healthcare. _IEEE Access_ [. 2018;6:56765-56781. https://doi.org/10.1109/ACCESS.2018.2873907](https://doi.org/10.1109/ACCESS.2018.2873907)
67. Castro D, Hickson S, Bettadapura V, et al. Predicting daily activities from egocentric images using deep learning. In: Proceedings of the
2015 ACM International Symposium on Wearable Computers (ISWC); 2015; Osaka, Japan.
68. Yacchirema DC, Sarabia-Jácome D, Palau CE, Esteve M. A smart system for sleep monitoring by integrating IoT with big data analytics.
_IEEE Access_ [. 2018;6:35988-36001. https://doi.org/10.1109/ACCESS.2018.2849822](https://doi.org/10.1109/ACCESS.2018.2849822)
69. Dubey H, Yang J, Constant N, Amiri AM, Yang Q, Makodiya K. Fog data: enhancing telehealth big data through fog computing. In:
Proceedings of the ASE BigData & Social Informatics (ASE BD & SI); 2015; Kaohsiung, Taiwan.
70. Ozen Y, Ozdemir O, Bandirmali N. Android based energy aware real-time location tracking system. Paper presented at: 2015 Seventh
International Conference on Ubiquitous and Future Networks; 2015; Sapporo, Japan.
71. Azimi I, Anzanpour A, Rahmani AM, et al. HiCH: hierarchical fog-assisted computing architecture for healthcare IoT. _ACM Trans Embed_
_Comput Syst_ [. 2017;16(5s):174:1-174:20. https://doi.org/10.1145/3126501](https://doi.org/10.1145/3126501)
72. Gia TN, Jiang M, Rahmani A, Westerlund T, Liljeberg P, Tenhunen H. Fog computing in healthcare Internet of Things: a case
study on ECG feature extraction. Paper presented at: 2015 IEEE International Conference on Computer and Information Technology;
Ubiquitous Computing and Communications; Dependable, Autonomic and Secure Computing; Pervasive Intelligence and Computing;
2015; Liverpool, UK.
73. Wang C, Wang Q, Shi S. A distributed wireless body area network for medical supervision. Paper presented at: 2012 IEEE International
Instrumentation and Measurement Technology Conference Proceedings; 2012; Graz, Austria.
74. Jusak J, Pratikno H, Putra VH. Internet of medical things for cardiac monitoring: paving the way to 5G mobile networks. Paper presented
at: 2016 IEEE International Conference on Communication, Networks and Satellite (COMNETSAT); 2016; Surabaya, Indonesia.
75. Mazilu S, Blanke U, Dorfman M, et al. A wearable assistant for gait training for Parkinson's disease with freezing of gait in out-of-the-lab
environments. _ACM Trans Interact Intell Syst_ [. 2015;5(1):5:1-5:31. https://doi.org/10.1145/2701431](https://doi.org/10.1145/2701431)
76. Tang H, Shi J, Lei K. A smart low-consumption IoT framework for location tracking and its real application. Paper presented at: 2016 6th
International Conference on Electronics Information and Emergency Communication (ICEIEC); 2016; Beijing, China.
77. Ghosh SK, Jamthe A, Chakraborty S, Agrawal DP. Secured wireless medical data transmission using modified elliptic curve
cryptography. In: Proceedings of the 3rd ACM MobiHoc Workshop on Pervasive Wireless Healthcare (MobileHealth); 2013; Bangalore,

India.

78. Rodriguez J, Goni A, Illarramendi A. Real-time classification of ECGs on a PDA. _IEEE Trans Inf Technol Biomed_ . 2005;9(1):23-34.
79. Cheng C, Liu Z, Hu C, Meng MQ. A novel wireless capsule endoscope with JPEG compression engine. Paper presented at: 2010 IEEE
International Conference on Automation and Logistics; 2010; Hong Kong.
80. Akrivopoulos O, Chatzigiannakis I, Tselios C, Antoniou A. On the deployment of healthcare applications over fog computing
infrastructure. Paper presented at: 2017 IEEE 41st Annual Computer Software and Applications Conference (COMPSAC); 2017;
Turin, Italy.
81. Meyer J, Kazakova A, Büsing M, Boll S. Visualization of complex health data on mobile devices. In: Proceedings of the 2016 ACM
Workshop on Multimedia for Personal Health and Health Care (MMHealth); 2016; Amsterdam, The Netherlands.
82. Rolim CO, Koch FL, Westphall CB, Werner J, Fracalossi A, Salvador GS. A cloud computing solution for patient's data collection in
health care institutions. Paper presented at: 2010 Second International Conference on eHealth, Telemedicine, and Social Medicine; 2010;
St. Maarten, the Netherlands Antilles.


HARTMANN ET AL . **23 of 25**


83. Fratu O, Pena C, Craciunescu R, Halunga S. Fog computing system for monitoring mild dementia and COPD patients - Romanian
case study. Paper presented at: 2015 12th International Conference on Telecommunication in Modern Satellite, Cable and Broadcasting
Services (TELSIKS); 2015; Nis, Serbia.
84. Akrivopoulos O, Amaxilatis D, Antoniou A, Chatzigiannakis I. Design and evaluation of a person-centric heart monitoring system over
fog computing infrastructure. In: Proceedings of the First International Workshop on Human-centered Sensing, Networking, and Systems
(HumanSys); 2017; Delft, the Netherlands.
85. Cerina L, Notargiacomo S, Paccanit MG, Santambrogio MD. A fog-computing architecture for preventive healthcare and assisted living in
smart ambients. Paper presented at: 2017 IEEE 3rd International Forum on Research and Technologies for Society and Industry (RTSI);
2017; Modena, Italy.
86. Borthakur D, Dubey H, Constant N, Mahler L, Mankodiya K. Smart fog: Fog computing framework for unsupervised clustering analytics
in wearable Internet of Things. Paper presented at: 2017 IEEE Global Conference on Signal and Information Processing (GlobalSIP);
2017; Montreal, Canada.

87. Polastre J, Szewczyk R, Culler D. Telos: Enabling ultra-low power wireless research. In: Proceedings of the 4th International Symposium
on Information Processing in Sensor Networks (ISPN); 2005; Los Angeles, CA.
[88. Maker and innovator products|IoT kernel description. Accessed September 28, 2018. https://www.intel.com/content/www/us/en/](https://www.intel.com/content/www/us/en/partner/solutions-alliance/program-overview.html)
[partner/solutions-alliance/program-overview.html](https://www.intel.com/content/www/us/en/partner/solutions-alliance/program-overview.html)
89. Shi Y, Ding G, Wang H, Roman HE, Lu S. The fog computing service for healthcare. Paper presented at: 2015 2nd International
Symposium on Future Information and Communication Technologies for Ubiquitous HealthCare (Ubi-HealthTech); 2015; Beijing,

China.

90. He S, Cheng B, Wang H, Huang Y, Chen J. Proactive personalized services through fog-cloud computing in large-scale IoT-based
healthcare application. _China Communications_ [. 2017;14(11):1-16. https://doi.org/10.1109/CC.2017.8233646](https://doi.org/10.1109/CC.2017.8233646)
91. Roy A, Roy C, Misra S, Rahulamathavan Y, Rajarajan M. Care: Criticality-aware data transmission in CPS-based healthcare systems. Paper presented at: 2018 IEEE International Conference on Communications Workshops (ICC Workshops); 2018;
Kansas City, MO.
92. Hosseini M, Tran TX, Pompili D, Elisevich K, Soltanian-Zadeh H. Deep learning with edge computing for localization of epileptogenicity
using multimodal rs-fMRI and EEG big data. Paper presented at: 2017 IEEE International Conference on Autonomic Computing (ICAC);
2017; Columbus, OH.

93. Mahmud R, Koch FL, Buyya R. Cloud-fog interoperability in IoT-enabled healthcare solutions. In: Proceedings of the 19th International
Conference on Distributed Computing and Networking (ICDCN); 2018; Varanasi, India.
94. Wang K, Shao Y, Xie L, Wu J, Guo S. Adaptive and fault-tolerant data processing in healthcare IoT based on fog computing. _IEEE Trans_
_Netw Sci Eng_ [. 2018:1. https://doi.org/10.1109/TNSE.2018.2859307](https://doi.org/10.1109/TNSE.2018.2859307)
95. Pace P, Aloi G, Gravina R, Caliciuri G, Fortino G, Liotta A. An edge-based architecture to support efficient applications for healthcare
industry 4.0. _IEEE Trans Ind Inform_ [. 2019;15(1):481-489. https://doi.org/10.1109/TII.2018.2843169](https://doi.org/10.1109/TII.2018.2843169)
[96. Mayo Clinic. Electrocardiogram (ECG or EKG). 2019. https://www.mayoclinic.org/tests-procedures/ekg/about/pac-2038498](https://www.mayoclinic.org/tests-procedures/ekg/about/pac-2038498)
97. Sun X, Zhang P, Sookhak M, Yu J, Xie W. Utilizing fully homomorphic encryption to implement secure medical computation in smart
cities. _Pers Ubiquit Comput_ [. 2017;21(5):831-839. https://doi.org/10.1007/s00779-017-1056-7](https://doi.org/10.1007/s00779-017-1056-7)
98. Elmisery AM, Rho S, Botvich D. A fog based middleware for automated compliance with OECD privacy principles in Internet of
Healthcare Things. _IEEE Access_ [. 2016;4:8418-8441. https://doi.org/10.1109/ACCESS.2016.2631546](https://doi.org/10.1109/ACCESS.2016.2631546)
99. Aujla GS, Chaudhary R, Kaur K, Garg S, Kumar N, Ranjan R. Safe: SDN-assisted framework for edge-cloud interplay in secure healthcare
ecosystem. _IEEE Trans Ind Inform_ [. 2019;15(1):469-480. https://doi.org/10.1109/TII.2018.2866917](https://doi.org/10.1109/TII.2018.2866917)
100. Elmisery AM, Rho S, Aborizka M. A new computing environment for collective privacy protection from constrained healthcare devices
to IoT cloud services. _Cluster Computing_ [. 2017. https://doi.org/10.1007/s10586-017-1298-1](https://doi.org/10.1007/s10586-017-1298-1)
101. Jia X, He D, Kumar N, Choo KKR. Authenticated key agreement scheme for fog-driven IoT healthcare system. _Wireless Networks_ . 2018.
[https://doi.org/10.1007/s11276-018-1759-3](https://doi.org/10.1007/s11276-018-1759-3)
102. Tao H, Bhuiyan MZA, Abdalla AN, Hassan MM, Zain JM, Hayajneh T. Secured data collection with hardware-based ciphers for IoT-based
healthcare. _IEEE Internet Things J_ [. 2019;6(1):410-420. https://doi.org/10.1109/JIOT.2018.2854714](https://doi.org/10.1109/JIOT.2018.2854714)
103. Tang W, Zhang K, Zhang D, Ren J, Zhang Y, Shen XS. Fog-enabled smart health: toward cooperative and secure healthcare service
provision. _IEEE Commun Mag_ . 2019;57(5):42-48.
104. Alabdulatif A, Khalil I, Yi X, Guizani M. Secure edge of things for smart healthcare surveillance framework. _IEEE Access_ .
[2019;7:31010-31021. https://doi.org/10.1109/ACCESS.2019.2899323](https://doi.org/10.1109/ACCESS.2019.2899323)
105. Saha R, Kumar G, Rai MK, Thomas R, Lim S. Privacy ensured _e_ -healthcare for fog-enhanced IoT based applications. _IEEE Access_ .
[2019;7:44536-44543. https://doi.org/10.1109/ACCESS.2019.2908664](https://doi.org/10.1109/ACCESS.2019.2908664)
106. Amin R, Kumar N, Biswas GP, Iqbal R, Chang V. A light weight authentication protocol for IoT-enabled devices in distributed cloud
computing environment. _Futur Gener Comput Syst_ [. 2018;78(Pt 3):1005-1019. https://doi.org/10.1016/j.future.2016.12.028](https://doi.org/10.1016/j.future.2016.12.028)
107. Zhou J, Lin X, Dong X, Cao Z. PSMPA: patient self-controllable and multi-level privacy-preserving cooperative authentication in distributed m-healthcare cloud computing system. _IEEE Trans Parallel Distributed Syst_ [. 2015;26(6):1693-1703. https://doi.org/10.1109/](https://doi.org/10.1109/TPDS.2014.2314119)

[TPDS.2014.2314119](https://doi.org/10.1109/TPDS.2014.2314119)

108. Ramli SN, Ahmad R, Abdollah MF, Dutkiewicz E. A biometric-based security for data authentication in Wireless Body Area Network (WBAN). Paper presented at: 2013 15th International Conference on Advanced Communications Technology (ICACT); 2013;
Pyeongchang, South Korea.


**24 of 25** HARTMANN ET AL .


109. Bhatia M, Sood SK. Exploring temporal analytics in fog-cloud architecture for smart office healthcare. _Mob Netw Appl_ [. 2018. https://doi.](https://doi.org/10.1007/s11036-018-0991-5)
[org/10.1007/s11036-018-0991-5](https://doi.org/10.1007/s11036-018-0991-5)
110. Verma P, Sood SK. Fog assisted-IoT enabled patient health monitoring in smart homes. _IEEE Internet Things J_ . 2018;5(3):1789-1796.
[https://doi.org/10.1109/JIOT.2018.2803201](https://doi.org/10.1109/JIOT.2018.2803201)
111. Sood SK, Mahajan I. A fog-based healthcare framework for Chikungunya. _IEEE Internet Things J_ [. 2018;5(2):794-801. https://doi.org/10.](https://doi.org/10.1109/JIOT.2017.2768407)

[1109/JIOT.2017.2768407](https://doi.org/10.1109/JIOT.2017.2768407)

112. Nazerfard E, Cook DJ. Using Bayesian networks for daily activity prediction. Paper presented at: Workshops at the Twenty-Seventh AAAI
Conference on Artificial Intelligence; 2013; Bellevue, WA.
113. Sood SK, Mahajan I. IoT-fog-based healthcare framework to identify and control hypertension attack. _IEEE Internet Things J_ .
[2019;6(2):1920-1927. https://doi.org/10.1109/JIOT.2018.2871630](https://doi.org/10.1109/JIOT.2018.2871630)
114. Basu S, Duch L, Peón-Quirós M, Atienza D, Ansaloni G, Pozzi L. Heterogeneous and inexact: Maximizing power efficiency of edge
computing sensors for health monitoring applications. Paper presented at: 2018 IEEE International Symposium on Circuits and Systems
(ISCAS); 2018; Florence, Italy.
115. Xu X, Lu Q, Wang T, et al. Edge segmentation: Empowering mobile telemedicine with compressed cellular neural networks. In:
Proceedings of the 36th International Conference on Computer-Aided Design (ICCAD); 2017; Irvine, CA.
116. El Kafhali S, Salah K. Performance modelling and analysis of Internet of Things enabled healthcare monitoring systems. _IET Networks_ .
[2019;8(1):48-58. https://doi.org/10.1049/iet-net.2018.5067](https://doi.org/10.1049/iet-net.2018.5067)
117. American Hospital Association. Fast facts on U.S. hospitals. 2017.
118. Tawalbeh LA, Mehmood R, Benkhlifa E, Song H. Mobile cloud computing model and big data analysis for healthcare applications. _IEEE_
_Access_ [. 2016;4:6171-6180. https://doi.org/10.1109/ACCESS.2016.2613278](https://doi.org/10.1109/ACCESS.2016.2613278)
119. Casola V, Castiglione A, Choo KR, Esposito C. Healthcare-related data in the cloud: challenges and opportunities. _IEEE Cloud Comput_ .
[2016;3(6):10-14. https://doi.org/10.1109/MCC.2016.139](https://doi.org/10.1109/MCC.2016.139)
120. Cavoukian A, Fisher A, Killen S, Hoffman DA. Remote home health care technologies: how to ensure privacy? build it in: privacy by
design. _Identity Inf Soc_ [. 2010;3(2):363-378. https://doi.org/10.1007/s12394-010-0054-y](https://doi.org/10.1007/s12394-010-0054-y)
121. Rahman MA, Hossain MS, Loukas G, et al. Blockchain-based mobile edge computing framework for secure therapy applications. _IEEE_
_Access_ [. 2018;6:72469-72478. https://doi.org/10.1109/ACCESS.2018.2881246](https://doi.org/10.1109/ACCESS.2018.2881246)
122. Sharma S, Chen K, Sheth A. Toward practical privacy-preserving analytics for IoT and cloud-based healthcare systems. _IEEE Internet_
_Comput_ [. 2018;22(2):42-51. https://doi.org/10.1109/MIC.2018.112102519](https://doi.org/10.1109/MIC.2018.112102519)
123. Ismail BI, Mostajeran Goortani E, Ab Karim MB, et al. Evaluation of docker as edge computing platform. Paper presented at: 2015 IEEE
Conference on Open Systems (ICOS); 2015; Bandar Melaka, Malaysia.
124. Taleb T. Toward carrier cloud: potential, challenges, and solutions. _IEEE Wirel Commun_ [. 2014;21(3):80-91. https://doi.org/10.1109/MWC.](https://doi.org/10.1109/MWC.2014.6845052)

[2014.6845052](https://doi.org/10.1109/MWC.2014.6845052)

125. Bernardos CJ, de la Oliva A, Serrano P, et al. An architecture for software defined wireless networking. _IEEE Wirel Commun_ .
[2014;21(3):52-61. https://doi.org/10.1109/MWC.2014.6845049](https://doi.org/10.1109/MWC.2014.6845049)
126. Taleb T, Mada B, Corici M, Nakao A, Flinck H. PERMIT: network slicing for personalized 5G mobile telecommunications. _IEEE Commun_
_Mag_ [. 2017;55(5):88-93. https://doi.org/10.1109/MCOM.2017.1600947](https://doi.org/10.1109/MCOM.2017.1600947)
127. Afolabi I, Ksentini A, Bagaa M, Taleb T, Corici M, Nakao A. Towards 5G network slicing over multiple domains. _IEICE Trans Commun_ .
2017;E100-B(11):1992-2006.
128. Hashmi US, Zaidi SAR, Imran A. User-centric cloud RAN: an analytical framework for optimizing area spectral and energy efficiency.
_IEEE Access_ [. 2018;6:19859-19875. https://doi.org/10.1109/ACCESS.2018.2820898](https://doi.org/10.1109/ACCESS.2018.2820898)
129. Hashmi U, Zaidi SAR, Darbandi A, Imran A. On the efficiency tradeoffs in user-centric cloud RAN. Paper presented at: 2018 IEEE
International Conference on Communications (ICC); 2018; Kansas City, MO.
130. Cetinkaya S, Hashmi US, Imran A. What user-cell association algorithms will perform best in mmWave massive MIMO ultra-dense
HetNets? Paper presented at: 2017 IEEE 28th Annual International Symposium on Personal, Indoor, and Mobile Radio Communications
(PIMRC); 2017; Montreal, Canada.
131. Bai T, Heath RW. Coverage and rate analysis for millimeter-wave cellular networks. _IEEE Trans Wirel Commun_ . 2015;14(2):1100-1114.
[https://doi.org/10.1109/TWC.2014.2364267](https://doi.org/10.1109/TWC.2014.2364267)
132. Andrews JG, Bai T, Kulkarni MN, Alkhateeb A, Gupta AK, Heath RW. Modeling and analyzing millimeter wave cellular systems. _IEEE_
_Trans Commun_ [. 2017;65(1):403-430. https://doi.org/10.1109/TCOMM.2016.2618794](https://doi.org/10.1109/TCOMM.2016.2618794)
133. Rappaport TS, Gutierrez F, Ben-Dor E, Murdock JN, Qiao Y, Tamir JI. Broadband millimeter-wave propagation measurements and
models using adaptive-beam antennas for outdoor urban cellular communications. _IEEE Trans Antennas Propag_ . 2013;61(4):1850-1859.
[https://doi.org/10.1109/TAP.2012.2235056](https://doi.org/10.1109/TAP.2012.2235056)
134. Aiman U, Vishwakarma VP. Face recognition using modified deep learning neural network. Paper presented at: 2017 8th International
Conference on Computing, Communication and Networking Technologies (ICCCNT); 2017; Delhi, India.
135. Ker J, Wang L, Rao J, Lim T. Deep learning applications in medical image analysis. _IEEE Access_ [. 2017;6:9375-9389. https://doi.org/10.](https://doi.org/10.1109/ACCESS.2017.2788044)

[1109/ACCESS.2017.2788044](https://doi.org/10.1109/ACCESS.2017.2788044)

136. Lakhanpal S, Gupta A, Agrawal R. Discover trending domains using fusion of supervised machine learning with natural language
processing. Paper presented at: 2015 18th International Conference on Information Fusion (Fusion); 2015; Washington, DC.
[137. Park J, Samarakoon S, Bennis M, Debbah M. Wireless network intelligence at the edge. CoRR; 2018. https://arxiv.org/abs/1812.02858](https://arxiv.org/abs/1812.02858)
138. Goodfellow I, Bengio Y, Courville A. _Deep Learning_ [. Cambridge, MA: MIT Press; 2016. http://www.deeplearningbook.org](http://www.deeplearningbook.org)


HARTMANN ET AL . **25 of 25**


139. Dean J, Corrado GS, Monga R, et al. Large scale distributed deep networks. In: _Advances in Neural Information Processing Systems 25_ .
Vol. 1. Red Hook, NY: Curran Associates Inc; 2012:1223-1231.

[140. Jin P, Yuan Q, Iandola F, Keutzer K. How to scale distributed deep learning? CoRR; 2016. http://arxiv.org/abs/1611.04581](http://arxiv.org/abs/1611.04581)
141. Schuiki F, Schaffner M, Gürkaynak FK, Benini L. A scalable near-memory architecture for training deep neural networks on large
in-memory datasets. _IEEE Trans Comput_ [. 2019;68(4):484-497. https://doi.org/10.1109/TC.2018.2876312](https://doi.org/10.1109/TC.2018.2876312)
142. Imran A, Zoha A, Abu-Dayya A. Challenges in 5G: how to empower SON with big data for enabling 5G. _IEEE Network_ . 2014;28(6):27-33.
[https://doi.org/10.1109/MNET.2014.6963801](https://doi.org/10.1109/MNET.2014.6963801)
143. Hashmi US, Darbandi A, Imran A. Enabling proactive self-healing by data mining network failure logs. Paper presented at: 2017
International Conference on Computing, Networking and Communications (ICNC); 2017; Santa Clara, CA.
144. Muhammad G, Alhamid MF, Alsulaiman M, Gupta B. Edge computing with cloud for voice disorder assessment and treatment. _IEEE_
_Commun Mag_ [. 2018;56(4):60-65. https://doi.org/10.1109/MCOM.2018.1700790](https://doi.org/10.1109/MCOM.2018.1700790)
145. Hossain MS, Muhammad G. Emotion-aware connected healthcare big data towards 5G. _IEEE Internet Things J_ . 2018;5(4):2399-2406.
[https://doi.org/10.1109/JIOT.2017.2772959](https://doi.org/10.1109/JIOT.2017.2772959)


**How to cite this article:** Hartmann M, Hashmi US, Imran A. Edge computing in smart health care systems:
Review, challenges, and research directions. _Trans Emerging Tel Tech_ [. 2019;e3710. https://doi.org/10.1002/ett.3710](https://doi.org/10.1002/ett.3710)


