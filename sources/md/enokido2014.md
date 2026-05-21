IEEE TRANSACTIONS ON INDUSTRIAL INFORMATICS, VOL. 10, NO. 2, MAY 2014 1627

## An Extended Simple Power Consumption Model for Selecting a Server to Perform Computation Type Processes in Digital Ecosystems


Tomoya Enokido, Member, IEEE, Ailixier Aikebaier, Member, IEEE, and Makoto Takizawa, Member, IEEE



Abstract—In information systems, applications are required to be
realized in the digital ecosystems, high performance systems, and
scalable systems. In these applications, a client first selects a server
in a cluster of servers and issues a request to the server. The request
is performed as a process in the server. In this paper, we consider
a computation process which mainly consumes the central processing unit (CPU) resources. Cooling devices, such as fans, consume
the electric power in addition to the CPU of a server. The rotation
speed of a fan is revved up in servers in order to decrease the
temperature of a server. Thus, the total power consumption of a
server depends on not only computational devices such as a CPU,
but also cooling devices. We discuss an extended simple power
consumption (ESPC) model of a server with a multicore CPU and
cooling devices to perform computation type processes. It is critical
to discuss how to select a server for each request issued by a client in
order to not only achieve performance objectives, but also reduce
the total power consumption of a system based on the ESPC model.
An improved power consumption laxity-based (IPCLB) algorithm
for selecting a server is proposed in this paper, where the minimum
power to be consumed is used to perform the process. We evaluate
the ESPC model and IPCLB algorithm in terms of power consumption and elapse time.


Index Terms—Distributed systems, ecosystem, energy-aware
information system, green internet technology (IT), power
consumption model.


I. I NTRODUCTION

# I NFORMATION systems, such as cyber-physical systems[1], digital ecosystems [2], [3], and cyber worlds [4], [6], are

going through a rapid evolution and giving significant influence
to industrial, business, and human societies. Huge volumes of
data are gathered from various kinds of system components, such
as sensors, computers, and network devices, and are manipulated
inscalableinformationsystems,suchas intelligent transportation
systems [7], [8] and building automation systems [9]. Information systems are composed of a huge number and many types of
components including computers and servers, as discussed in


Manuscript received April 26, 2012; revised May 13, 2013; accepted January
22, 2014. Date of publication January 30, 2014; date of current version May 02,
2014. Paper no. TII-12-0305.
T. Enokido is with the Faculty of Business Administration, Rissho University,
Shinagawa, Tokyo 141-8602, Japan (e-mail: eno@ris.ac.jp).
A. Aikebaier is with the National Institute of Information and
Communications Technology, Koganei, Tokyo 184-8795, Japan (e-mail:
alisher.akber@computer.org).
M. Takizawa is with the Department of Advanced Sciences, Faculty of
Science and Engineering, Hosei University, Koganei-shi, Tokyo 184-8584,
Japan (e-mail: makoto.takizawa@computer.org).
Color versions of one or more of the figures in this paper are available online at
http://ieeexplore.ieee.org.
Digital Object Identifier 10.1109/TII.2014.2303315



Internet of Things (IoT) [10], [11]. Here, various kinds of client
requests with quality of service (QoS) requirements have to be
handled.These scalable applications are required to be realized in
the digital ecosystems, cyber-physical systems and cyber worlds,
and high performance and scalable computing systems. Scalable
information systems, such as peer-to-peer (P2P) overlay networks [4], [5] and cloud computing systems [12], [13], are
composed of servers and consume a large amount of electric
power. For example, the Google data centers consumed 2 259
998 (MWh) of electric power in 2010 [14]. This is about 10% of
the electricity usage of data centers in the world. It is critical to
discuss how to realize not only high performance and scalable
information systems, but also energy-aware information systems

–

[2], [3], [15] [19]. In mobile computing systems [3], [20], [21],
routing and query processing algorithms are discussed to reduce
the battery power consumption in each node. In [3], a network
structure and access method to broadcast mobile data in digital
ecosystems are discussed. The paper [20] discusses a context
provisioning architecture based on cloud infrastructure by which
complex query processing on mobile devices can be reduced. In

[21], an energy-efficient handover mechanism is discussed to
reduce the global positioning system (GPS) sampling interval
gradually. On the other hand, various kinds of smart grid systems

[22], [23] are discussed to efficiently deliver electric power using
information and communication technologies (ICTs). In [22],
potential applications and communications requirements are
discussed to realize a smart grid architecture. An energy management system by using fully connected neuron networks
combined with optimal power flow is proposed for the optimal
operation of smart grids in [23]. In this paper, we propose a novel
power consumption model of a server and discuss how to reduce
the total power consumption of a cluster of servers to perform
application processes based on the model.

–
In energy-aware information systems [2], [3], [15] [19], we
have to reduce the total electric power consumption of information systems to perform application processes. Applications are
classified into computation [24], [25], communication [26],
storage [27], and general types of applications [28], [29]. The
simple power consumption (SPC) model [24], [28] is discussed
to show how a server consumes the electric power to perform
application processes. In the SPC model, if at least one process is
performed, the electric power is maximally consumed on a
server. Here, the more the number of processes are concurrently
performed, the larger theamount of electric power is consumed
on a server since it takes longer time to perform each of the
processes on the server. The SPC model holds on a server with a



1551-3203 © 2014 IEEE. Personal use is permitted, but republication/redistribution requires IEEE permission.
See http://www.ieee.org/publications_standards/publications/rights/index.html for more information.


1628 IEEE TRANSACTIONS ON INDUSTRIAL INFORMATICS, VOL. 10, NO. 2, MAY 2014


single-core central processing unit (CPU). Based on the SPC
model, algorithms to select a server in a set of possible servers are
discussed to reduce the total power consumption of a cluster of

–
servers for each type of applications [24] [26], [28], [29].



A server is equipped with cooling devices, such as fans, on the
CPU. In current servers, the rotation speed of each fan can be
changed to keep the temperature, especially the CPU, cooler. The
power consumption of fans increases if the temperature is getting
higher. In the SPC model, the rotation speed of each fan is
assumed to be fixed, i.e., the power consumption of each fan is
constant. The more processes concurrently performed, the higher
the temperature of a server. Then, the rotation speed of each fan is
revved up and more power is consumed. Thus, the total power
consumption of a server depends on not only the power consumption of the CPU, but also cooling devices. The extended
SPC (ESPC) model [30] of a server is proposed to perform
processes of computation where the power consumption of
cooling devices are considered. CPUs with multiple cores

[31] are equipped for current servers. In this paper, the ESPC
model is extended to hold for the current servers by considering
the number of cores in a CPU, in addition to the cooling devices.

In this paper, we consider computation type applications such
as scientific computing. We validate the ESPC model by measuring the power consumption of types of servers to perform
processes. In information systems, a client issues a request to a
server and the server mainly consumes computation resources to
perform the request as a process. One server has to be selected for
each request in a cluster of servers. The power consumption
laxity-based (PCLB) algorithm [24] to select a server is discussed
to reduce the total power consumption of servers for computation
type applications. Here, the power consumption of cooling
devices is not considered and each server is assumed to be

equipped with a single-core CPU. We discuss the improved
PCLB (IPCLB) algorithm based on the ESPC model. Here, a
server is selected in a cluster of servers with multicore CPUs, so
that the total power consumption of servers with fans and a
multicore CPU can be reduced. We evaluate the IPCLB algorithm for selecting a server for each request in a cluster in terms of
total power consumption and elapse time compared with the
basic round-robin (RR) [33] algorithm.

In Section II, we first discuss the computation model of a
server. In Section III, we discuss the ESPC model of a server for
computation type applications. In Section IV, we discuss the
IPCLB algorithm to reduce the total power consumption of
servers. In Section V, we validate the power consumption
models, ESPC and SPC models, by measuring the power consumption and execution time of a server. We also evaluate the
IPCLB algorithm compared with the RR algorithm in terms of
total power consumption and elapse time.


II. S YSTEM M ODEL


A. SC Model


Let be a cluster of multiple servers, ( ). A
client issues a request to a server in the server cluster to
obtain the computation service. A client first issues a request
to a load balancer . The load balancer selects one server



Fig. 1. Computation degradation ratio ( ).


in the server cluster and forwards the request to the server .
On receipt of the request, a process for the request is
created and performed onthe server .Then, the server sends a
reply to the client . Here, a notation shows a process
performed on a server . A term process means an application
process to be performed on a server for a request in this paper. Let

be a set of current processes being performed on a server
at time . . Processes which are being
performed and already terminated are current and previous at
time, respectively. Suppose a process is performed on a

server .

1)


2)


The higher the number of processes that are concurrently
performed, the longer the time it takes to perform each of
the processes on a server . We assume that each server is
equippedwith one multicore CPU. Let be the number of cores
in the CPU of a server . Let be the computation
degradation ratio of a server at time .
if . if

. In this paper, is assumed to be

where . Here, the constant depends on the type of a

server . If is 1, the elapse time lineally increases for the
number of processes onthe server .Suppose .
If three processes are concurrently performed on a server
with a single-core CPU ( ), i.e., at time,
. Here, the effective computation
rate decreases by 6% as shown in Fig. 1.

We consider the computation rate to perform a process
on a server at time . Here, the total amount of computation
time of a process is defined to be, i.e., how long it takes
to perform the process on the fastest server in a cluster of
servers.Thecomputation rate gives the ratio ofcomputation
ofaprocess tobedoneonaserver attime tothetotal amount
of computation of the process . if a process is
exclusively performed on a fastest server . Next, suppose a
process isexclusivelyperformed ona slowerserver . Here, the


ENOKIDO et al.: ESPC MODEL FOR SELECTING A SERVER TO PERFORM COMPUTATION TYPE PROCESSES 1629



computation rate is given as . If is
10% longer than, .
Suppose a server is equipped with a dual-core CPU
( ) composed of cores and . If a pair of processes
and are concurrently performed on the server at time,
the processes and are performed on different cores. Here,
the computation rate . Next,
more than two processes, say three processes,, and, are
performed on the server at time . Here, suppose
the total amount of computation time of each process is the
same ( ), i.e., . One process,
say, is performed on one core and a pair of processes,
and, are performed on another core . Hence,
on the core,

a server at time as follows:


The maximum computation rate of a process on a
server shows, where the process is exclusively performed on one core. .
shows how many computation steps of a process
are performed on a server at time . indicates the ratio
of to the maximum number . In this

paper, we assume that CPU resources are uniformly allocated to
every current process in each server . That is, if a CPU is
composed of multiple cores, processes are uniformly allocated to
each core.

A simple computation ( ) model [25] is defined in terms of
computation rate as follows:


for every pair of different processes and on a server .
The SC model means that any process is performed on a server

shows the effective computation rate of a server at time . On
the other hand, indicates the computation overhead at time, e.g., process switch. Suppose only one process is
exclusively performed on each server at time . If a server is
faster than another server, for every
process . For every process, for a fastest server
in the server set .

Next, suppose that a process starts and terminates on a
server at time and, respectively. Here,
. Here, . shows the

total amount of computation to be performed by a process . The
computation laxity (s) of a process on a server at time
is given as follows:



Fig. 2. Execution time of current knot.


The computation laxity shows how much computation
time the server has to spend to perform the process at time .


B. Concurrent Execution of Processes


Each process starts on a server at time and terminates
at time . A process precedes another process on a server
( ) if < . A process is interleaved with
another process on a server ( ) if or
. A process is connected with another process
on a server ( ) if and . A schedule
is a partially ordered set of processes performed on a server
in the relations and . Here, a knot [32] is a
closure subset { } of processes in a schedule
which are connected with a process . That is, each process is
connected with every process in a knot, but is not connected with
any process which is not in the knot. The schedule is divided
into pairwise disjointing knots . Let and be a
pair of processes in a knot where first starts at time
and lastly terminates at time . The execution time of
the knot is .

Let be a knot in a schedule of a server, where and
are the starting time and termination time, respectively. The
execution time of the knot is where

.

We consider three processes (,, and ) as shown in Fig. 2:
1) ; 2), ; and 3) .
From initial time to, only one process is performed. Here,
. The effective computation rate is 1. Then, a
process starts at time . From to, a pair of the processes
and are performed. . The effective
computation rate is 0.99. At time, a process starts.
. The effective computation rate
decreases to 0.98. At time, the process terminates. Hence,


where


.


III. P OWER C ONSUMPTION M ODELS


We discuss a power consumption model to show how a server

consumes electric power to perform processes. Let
and be the maximum and minimum electric power
consumption rates (W) of a server ( ), respectively.
shows the electric power consumption rate (W) of
a server at time . Here, .


1630 IEEE TRANSACTIONS ON INDUSTRIAL INFORMATICS, VOL. 10, NO. 2, MAY 2014


the electric power is maximally consumed on a server, i.e.,
. If <, the electric power consumption rate linearly increases for the number
of current processes.

As the number of processes increases, the power consumption rate is changed as shown in Figs. 3 and 4. As the number
of processes decreases, the power consumption rate is also
changed. We have to discuss further how the power consumption rate of a server is reduced as the number of processes
decreases.



Fig. 3. SPC model.


Fig. 4. ESPC model.


( ) shows the maximum power consumption rate
where a rotation speed of each fan is fixed to be minimum. In our
previous studies [24], [25], the SPC model for a server is
proposed where the power consumption rate of the server
at time is given in (3). Here, .


If at least one process is performed at time, a server
consumes electric power at fixed rate, i.e.,
. Otherwise, the electric power consumption rate
of the server is minimum. Thus, the SPC model is a twostate model since is either or as shown in

Fig. 3.

The power consumption rate of a server actually depends on
the rotation speed of its fans. The model [30] for a server
is given as follows:


where is the increasing ratio of the power consumption rate on
a server . Here, if - and if
as shown in Fig. 4. If, the electric power consumption rate is minimum, . is the minimum

number of concurrent processes where the power consumption
rate on the server is maximally consumed. If,



IV. A S ERVER S ELECTION A LGORITHM


A. Estimation of Power Consumption Laxity


We discuss how to estimate the total power consumption
laxity (Ws) of a server at time . is a set of
current processes in a server at time . .

at initial time . Suppose a new process is started
on the server at time . The process is added to the set
. If the process terminates, the process is removed
in the set . We assume that the minimum computation
time of each process is a priori defined. For example,
the minimum execution time of each transaction is
fixed in well-formed applications. At time, a process starts
on a server, the computation laxity is .
As discussed in the Section III, the computation laxity
of each current process in the set is decremented by
at time . Here, shows the amount
of computation the process spends at time . The computation
rate of a server is assumed to be uniformly allocated to
each current process as discussed in Section II. The computation
rate is given in (1). If the computation laxity gets 0 at
time, the process terminates.
Given the process set at time, we can estimate time
when each process in to terminate and the power
consumption laxity of the server . The power consumption laxity is given by the following procedure PLaxity
(, ):


PLaxity(, ) {


if, return(0);


; /* formulas (3) and (4). */


for each current process in, {


;


/* laxity is decremented. */


if, ;


/* is terminated. */


}


return( + PLaxity(, [unit time]));


}


ENOKIDO et al.: ESPC MODEL FOR SELECTING A SERVER TO PERFORM COMPUTATION TYPE PROCESSES 1631


Fig. 6. Power consumption laxity.



Fig. 5. Computation laxity: (a) first round; (b) second round; and (c) third round.


Suppose three processes,,, and, are performed on a
server with a single-core CPU at time as shown in Fig. 5.
. We assume the computation laxity
,, and for the processes,, and, respectively. The maximum computation
rate of the server is 0.9. We assume every process

has the same minimum computation time (s).
At time, the computation rate decreases to
since the processes
,, and are concurrently performed on the server
and as shown in Fig. 5(a). In Fig. 5(a), the hatched
area shows the computation laxity to perform the
processes,, and at time . Each process is performed
at the same rate . The computation laxity of
each process is decremented by 0.294 at each time
( ). Hence, the computation laxity gets 0
at time since . Here,
as shown in Fig. 5(b). The computation

for processes and, re
spectively. Here, the hatched area shows the computation laxity

at time . The computation rate increases



to since the number

of current processes decreases to two. Each of the processes
and is performed at rate . The computation
laxity of each process is decremented by 0.4455 at each time.
Hence, the computation laxity gets 0 at time
since . Here, as
shown in Fig. 5(c). The computation laxity
. Here, the hatched area
shows the computation laxity at time . The process
is performed at rate 0.9. Hence, gets 0 at time
. Here, the process terminates
at time, i.e., and then no process is performed
after .

Fig. 6 shows the power consumption rate of the server
with the computation rate ( ) to perform processes at time . In
the ESPC model, the power consumption rate ( ) is given in
(3). We assume (W), (W),,
(W), and, respectively. At time to,
three processes,, and are performed on the server .
Hence, the power consumption rate

( ) (W) since

< . At time to, a pair of processes and

are performed on the server . The power consumption
rate decreases to (W) since
the number of current processes decreases. At time to,
only one process is performed on the server .
(W). The hatched area
shows the power consumption laxity of the server
at time where three processes,, and are per
formed on the server . Here,

(Ws).


B. IPCLB Algorithm


Suppose a client issues a request to a load balancer to
perform a process at time . In the IPCLB algorithm, a server


1632 IEEE TRANSACTIONS ON INDUSTRIAL INFORMATICS, VOL. 10, NO. 2, MAY 2014


TABLE I

S ERVERS FOR V ALIDATION OF THE M ODELS


is selected at time for the new process, whose power
consumption laxity is minimum in a server cluster .
In the load balancer, the power consumption laxity to
perform not only every current process, but also the new process

on each server, is calculated in the procedure PLaxity(, )
at time . A process is first added to the set . Then, the
load balancer selects a server where PLaxity(, ) is
minimum in the server cluster at time . The load balancer

issues a request to the server . A process for the request is
created and performed on the server . Then, the reply is sent to
the client . In the IPCLB algorithm, the power consumption
of cooling devices compared with the PCLB algorithm is
considered.

Fig. 7. Elapse time of server .



V. E VALUATION


A. Validation of the Models


1) Environment: We would like to show that the ESPC model
holds for a server. We measure the amount of electric power a
server consumes to perform the number of concurrent
processes [34]. The power consumption [ ] of
server is measured for each 100 (ms) by the meter UWmeter [34].
We consider three servers,, and as shown in Table I. The
server is equipped with a dual-core CPU. The server is
equipped with a quad-core CPU. The server is equipped with a
single-core CPU. Thus,,, and . A
request process is implemented in C language and invokes
a function to calculate a square root 23 000 times. The minimum
execution time and of each process is 1 (s) on a
pair of servers and, respectively, where the process is
exclusively performed. On the other hand, the minimum
execution time of each process is 1.3 (s) on the
server, where the process is exclusively performed on
the server . Hence, (s). The
maximum computation rates of the servers,, and are
( ) and ( ),
respectively.

We carry out two types of experimentations on the server,
, and . In the experimentation, the number
of processes are concurrently performed on the server where a
fan control function is enabled. On the other hand, the experimentation is the same as except that the fan control
function is disabled, i.e., the rotation speed of fans is minimum
and is not changed in the experimentation. We carry out only the
experimentation on a pair of the servers and since
the servers and cannot change the rotation speed of fans.
In the experimentations and, the function to
change the CPU clock frequency in the servers is disabled.



2) Computation model: Fig. 7showsthe elapse time to perform
the total number ( ) of processes concurrently
performed on the server . The more the number of processes
is concurrently performed, the longer the time it takes to perform
every concurrent process. and show elapse
time to perform the total number of concurrent processes in
the experimentations and, respectively. Here, the
elapse time and for .
and for . This means

if

( ). We obtain a pair of approximated formulas

and (s) to show the elapse time on
the server for - ( ) by using the least-squares method
in the experimentations and, respectively. Thus, a
pair of the elapse time and is almost the
same. Here, the elapse time on a server for an
experimentation type lineally increases for the

number of processes as follows:


                   

In the experimentation on the server,,,
and . Hence, (s) for 1 .
(s) for                       - . For
example, (s) for . The
computation rate is 1 for on the server as
(1) since the server is equipped with a dual-core CPU.

for                   - . For example, the
computation rate is for

.

Fig. 8 shows the elapse time to perform the total
number ( ) of concurrent processes on the server


ENOKIDO et al.: ESPC MODEL FOR SELECTING A SERVER TO PERFORM COMPUTATION TYPE PROCESSES 1633


Fig. 10. Power consumption rate (W) of server .

Fig. 8. Elapse time of server .



Fig. 9. Elapse time of server .


with a quad-core CPU ( ) in the experimentation .

show the elapse time on the server for - ( ) by using
the least-squares method in the experimentation .
(s). The elapse time on a server
lineally increases for the number of concurrent processes as

on the server from (1) since the server is equipped with a
quad-core CPU. For -, is .
For example, for .

Fig. 9 shows the elapse time to perform the total

number ( ) of processes on the server with a singlecore CPU ( ) in the experimentation . Here,
(s) for . We obtain an approximated
formula to show the elapse time on the server for
 - ( ) by using the least-squares method in the experimentation . (s). The elapse time
on a server lineally increases for the number of
concurrent processes as presented in (5). In the experimentation




3) Power Consumption Model: Next, we measure the power
consumption rate of the server . Fig. 10 shows the power
consumption rate of the server to perform the total number
of concurrent processes. In the experimentation, the
power consumption rate is around 175 (W) for . The
power consumption rate is minimum 97 (W) for . On
the other hand, the power consumption rate lineally increases
for in the experimentation . The power
consumption rate is maximum 224 (W) for - . The
power consumption rate is minimum 97 (W) for . We
obtain a pair of approximated formulas and
, which gives the power consumption rates (W) of
the server to perform the total number of concurrent
processes in the experimentations and,
respectively, as follows:


                 

As shown in (6) and Fig. 10, the ESPC model holds for the
server . Here, (W), (W),
(W), and in (6) of the EPSC model.
On the other hand, the server without control function of
fans follows the SPC model as shown in (7). Here,
and (W).
Fig. 11 shows the power consumption rate of the server to
perform the total number of concurrent processes. In the
experimentation, the power consumption rate is around
155 (W) for . The power consumption rate is minimum
96 (W) for . We obtain a pair of approximated formulas
of the power consumption rate (W) of the server


1634 IEEE TRANSACTIONS ON INDUSTRIAL INFORMATICS, VOL. 10, NO. 2, MAY 2014


TABLE II

S ERVERS FOR E VALUATION OF S ELECTION A LGORITHM


[ (s) for ].



Fig. 11. Power consumption rate (W) of server .


Fig. 12. Power consumption rate (W) of server .


to perform the total number of concurrent processes in the
experimentation as follows:


As shown in (8) and Fig. 11, the SPC model holds for the
server . From (8), (W) and (W) in
the SPC model.


Fig. 12 shows the power consumption rate of the server to
perform the total number of concurrent processes. In the
experimentation, the power consumption rate is around
142 (W) for . The power consumption rate is minimum
105 (W) for . We obtain a pair of approximated formulas
of the power consumption rate (W) of the server
to perform the total number of concurrent processes in the
experimentation as follows:


As shown in (9) and Fig. 12, the SPC model holds for the
server . From (9), (W) and (W) in
the SPC model.


B. Evaluation of Selection Algorithm


1) Environment: We evaluate the IPCLB algorithm in terms of
the total power consumption and elapse time compared with the
RR algorithm [33] through simulation. There are six servers



as shown in Table II, . The
parameters of each server ( ) are defined
based on the experimentations presented in Section V-A.
From experimentation, the ESPC model holds for the server

which is equipped with a dual-core CPU ( ). The
maximum computation rate of the server is 1.0.
The parameter in the computation degradation ratio
is 1. According to (6), (W), (W),
(W),, and . Here, the parameters
of the server are the same as the server . The server is

equipped with a quad-core CPU ( ) and the SPC model
holds for the server . The maximum computation rate
of the server is 1.0. The parameter in the computation
degradation ratio is 1. According to (8), (W)
and (W). Here, the parameters of the server are
the same as the server . The server is equipped with a
single-core CPU ( ) and the SPC model holds for the
server . The maximum computation rate of the server
is 0.76. The parameter in the computation degradation
ratio is 1. According to (9), (W) and
(W). Here, the parameters of the server are

the same as the server .

The total number of processes are issued to the six servers
in the total simulation time 900 (s). The minimum
computation time of each process on the fastest server is
randomly selected between 1 and 5 (s) as a real number. For
example, if of a process is 5 (s), it takes 5 (s) to
exclusively perform the process on the fastest server . On
the other hand, it takes 7 (s) for the server to perform the
process . Here, for each server .
The starting time of each process is randomly selected between 0
and 900 (s) in the simulation time. In the evaluation, the IPCLB
and RR algorithms are performed on the same traffic pattern.
Types of RR algorithms are widely used in load balancers. The
RR algorithms aim at achieving performance objectives such as
minimization of average response time. However, power consumption is not considered.

2) Total Power Consumption: Fig. 13 shows the total power
consumption (kWs), which is obtained by subtracting the power
consumption of each server in the idle state from the
total power consumption during the simulation, i.e., the power
consumption for total number of processes. In the IPCLB
algorithm, a server whose total power consumption laxity
is minimum is selected for a process at time . In the
IPCLB algorithm, the power consumption can be more reduced


ENOKIDO et al.: ESPC MODEL FOR SELECTING A SERVER TO PERFORM COMPUTATION TYPE PROCESSES 1635



Fig. 13. Total power consumption (kWs) of servers.


Fig. 14. Elapse time (s).


than the RR algorithm. For example, if, the total power
consumption of the servers in the IPCLB and RR algorithms are
114 and 193 (kWs), respectively. This means the total power
consumption can decrease by 40% in the IPCLB algorithm
compared with the RR algorithm.

3) Elapse Time: Fig. 14 shows the elapse time (s) to perform
the total number of processes in the IPCLB and RR algorithms.
For, the elapse time of the IPCLB and RR algorithms
are almost the same since servers hold enough computation
resources to perform each process. For, the number of
computation-overloaded servers in the RR algorithm more
increases than the IPCLB algorithm. Hence, the elapse time in
the RR algorithm increases for the total number of processes.
However, the elapse time of the IPCLB algorithm increases a
little bit for the total number of processes. This means the
computation resource of servers is more efficiently used in the
IPCLB algorithm than the RR algorithm.

From the evaluation results, we conclude that the total power
consumption and elapse time can be more reduced in the IPCLB
algorithm than the RR algorithm. Therefore, the IPCLB algorithm is more useful than the RR algorithm.


VI. C ONCLUDING R EMARKS


–
In the SPC model for computation applications [24] [26],

[28], if at least one application process is performed on a server,
the electric power is maximally consumed on the server. In
current servers, the rotation speed of the fans can be changed
depending on the temperature of the servers and multicore CPUs
are equipped. Here, the power consumption rate of a server does



not follow the SPC model. In the ESPC model [30], the power
consumption of a server depends on not only the power consumption of CPU, but also the rotation speed of each fan. In this
paper, we improved the ESPC model so as to hold for a server
with a multicore CPU. Then, we proposed the IPCLB algorithm
to select a server in a cluster of multiple servers, so that the total
power consumption of servers can be reduced. We showed the
ESPC model holds for a server with fan control and a multicore

CPU by measuring the power consumption of servers. The ESPC
model is used to select a server in a cluster of servers. We

evaluated the IPCLB algorithm in terms of the power consumption of servers and the elapse time compared with the RR
algorithm. We showed that servers consume the smaller amount
of power in the IPCLB algorithm than the RR algorithm. In
addition, the elapse time to perform the same traffic pattern is
smaller in the IPCLB algorithm than the RR algorithm. Hence,
the IPCLB algorithm is more useful than the RR algorithm.

We are also modeling the reduction of power consumption
rate as the number of processes decrease.


R EFERENCES


[1] T. Facchinetti and M. L. Della Vedova, “Real-time modeling for direct load


”
control in cyber-physical power systems, IEEE Trans. Ind. Informat.,

–
vol. 7, no. 4, pp. 689 698, Nov. 2011.

[2] A. Waluyo, W. Rahayu, D. Taniar, and B. Srinivasan, “A novel structure

and access mechanism for mobile broadcast data in digital ecosystems,”
IEEE Trans. Ind. Electron., vol. 58, no. 6, pp. 2173–2182, Jun. 2011.

[3] G. Zhao, K. Xuan, W. Rahayu, D. Taniar, M. Safar, M. Gavrilova et al.,

“Voronoi-based continuous nearest neighbor search in mobile navigation,”
IEEE Trans. Ind. Electron., vol. 58, no. 6, pp. 2247–2257, Jun. 2011.

[4] L. Barolli and F. Xhafa, “JXTA-OVERLAY: A P2 P platform for distrib
uted, collaborative and ubiquitous computing,” IEEE Trans. Ind. Electron.,

–
vol. 58, no. 6, pp. 2163 2172, Jun. 2011.

[5] J. Yan and V. Vyatkin, “Distributed software architecture enabling peer-to
peer communicating controllers,” IEEE Trans. Ind. Electron., vol. 9, no. 4,

–
pp. 2200 2209, Nov. 2013.

[6] T. Enokido and M. Takizawa, “Purpose-based information flow control for

cyberengineering,” IEEETrans.Ind.Electron.,vol.58,no.6,pp.2216–2225,
Jun. 2011.

[7] M. Kafai and B. Bhanu, “Dynamic Bayesian networks for vehicle classifi

” –
cation in video, IEEE Trans. Ind. Informat., vol. 8, no. 1, pp. 100 109,
Feb. 2012.

[8] D. Herrero-Perez and H. Martinez-Barbera, “Modeling distributed trans
portation systems composed of flexible automated guided vehicles in
flexible manufacturing systems,” IEEE Trans. Ind. Informat., vol. 6, no. 2,

–
pp. 166 180, May 2010.

[9] S. Runde and A. Fay, “Software support for building automation require

—
ments engineering An application of semantic web technologies in

” –
automation, IEEE Trans. Ind. Informat., vol. 7, no. 4, pp. 723 730,
Nov. 2011.

[10] S. Hodges, S. Taylor, N. Villar, J. Scott, D. Bial, and P. T. Fischer,


“ ”
Prototyping connected devices for the internet of things, IEEE Comput.,

–
vol. 46, no. 2, pp. 26 34, Feb. 2013.

[11] S. Li, L. D. Xu, and X. Wang, “Compressed sensing signal and data

acquisition in wireless sensor networks and Internet of Things,” IEEE

–
Trans. Ind. Informat., vol. 9, no. 4, pp. 2177 2186, Nov. 2013.

[12] R. L. Grossman, “The case for cloud computing,” IT Professional, vol. 11,


–
no. 2, pp. 23 27, 2010.

[13] F. Tao, Y. L. Li, L. Xu, and L. Zhang, “FC-PACO-RM: A parallel method

for service composition optimal-selection in cloud manufacturing system,”

–
IEEE Trans. Ind. Informat., vol. 9, no. 4, pp. 2023 2033, Nov. 2013.

[14] Google. (2012). “Google Green: The Big Picture” [Online]. Available:

http://www.google.com/green/the-big-picture.html

[15] R. Bianchini and E. V. Carrera, “Analytical and experimental evaluation

of cluster-based network servers,” World Wide Web, vol. 3, no. 4,

–
pp. 215 229, 2000.

[16] R. Bianchini and R. Rajamony, “Power and energy management for server


” –
systems, IEEE Comput., vol. 37, no. 11, pp. 68 74, Nov. 2004.


1636 IEEE TRANSACTIONS ON INDUSTRIAL INFORMATICS, VOL. 10, NO. 2, MAY 2014




[17] T. Heath, B. Diniz, E. V. Carrera, W. Meira, and R. Bianchini, “Energy
conservation in heterogeneous server clusters,” in Proc. 10th ACM
SIGPLAN Symp. Principles Practice Parallel Programm. (PPoPP’05),
Chicago, IL, USA, pp. 186–195.

[18] S. Hemmert, “Green HPC: From nice to necessity,” Comput. Sci. Eng.,

–
vol. 12, no. 6, pp. 8 10, 2010.

[19] R. Murphy, T. Sterling, and C. Dekate, “Advanced architectures and
execution models to support green computing,” Comput. Sci. Eng., vol. 12,

–
no. 6, pp. 38 47, 2010.

[20] S. L. Kiani, A. Anjum, N. Bessis, R. Hill, and M. Knappmeyer, “Energy
conservation in mobile devices and applications: A case for context parsing,
processing and distribution in clouds,” Mobile Inf. Syst., vol. 9, no. 1,

–
pp. 1 17, 2013.

[21] Y. Kim, S. Lee, S. Lee, and H. Cha, “A GPS sensing strategy for accurate
and energy-efficient outdoor-to-indoor handover in seamless localization

” –
systems, Mobile Inf. Syst., vol. 8, no. 4, pp. 315 332, 2012.

[22] V. C. Gungor, D. Sahin, T. Kocak, S. Ergut, C. Buccella, C. Cecati et al., “A
survey on smart grid potential applications and communication requirements,” IEEE Trans. Ind. Informat., vol. 9, no. 1, pp. 28–42, Feb. 2013.

[23] P. Siano, C. Cecati, H. Yu, and J. Kolbusz, “Real time operation of smart
grids via FCN networks and optimal power flow,” IEEE Trans. Ind.

–
Informat., vol. 8, no. 4, pp. 944 952, Nov. 2012.

[24] T. Enokido, A. Aikebaier, and M. Takizawa, “A model for reducing power
consumption in peer-to-peer systems,” IEEE Syst. J., vol. 4, no. 2,

–
pp. 221 229, Jun. 2010.

[25] T. Enokido, A. Aikebaier, and M. Takizawa, “Process allocation algorithms
for saving power consumption in peer-to-peer systems,” IEEE Trans. Ind.
Electron., vol. 58, no. 6, pp. 2097–2105, Jun. 2011.

[26] T. Enokido, K. Suzuki, A. Aikebaier, and M. Takizawa, “Algorithms
for reducing the total power consumption in data communication-based
applications,” in Proc. IEEE 24th Int. Conf. Adv. Inf. Netw. Appl. (AINA),
Barcelona, Spain, 2010, pp. 142–149.

[27] T. Inoue, A. Aikebaier, T. Enokido, and M. Takizawa, “Algorithms for
selecting energy-efficient storage servers in storage and computation oriented applications,” in Proc. IEEE 26th Int. Conf. Adv. Inf. Netw. Appl.
(AINA), Fukuoka, Japan, 2012, pp. 920–927.

[28] T. Enokido, A. Aikebaier, and M. Takizawa, “An integrated power consumption model for communication and transaction based applications,”
in Proc. IEEE 25th Int. Conf. Adv. Inf. Netw. Appl. (AINA), Biopolis,
Singapore, 2011, pp. 695–702.

[29] T. Enokido and M. Takizawa, “An integrated power consumption model for
distributed systems,” IEEE Trans. Ind. Electron., vol. 60, no. 2,

–
pp. 824 836, Feb. 2013.

[30] T. Enokido and M. Takizawa, “An extended power consumption model for
distributed applications,” in Proc. IEEE 26th Int. Conf. Adv. Inf. Netw. Appl.
(AINA), Fukuoka, Japan, 2012, pp. 912–919.

[31] Intel Corporation. (2010). Intel Xeon Processor 5600 Series: The Next
Generation of Intelligent Server Processors, White paper [Online]. Available: http://www.intel.com/content/www/us/en/processors/xeon/xeon-5600brief.html

[32] J. H. Conway and C. M. Gordon, “Knots and links in spatial graphs,”

–
J. Graph Theory, vol. 7, no. 4, pp. 445 453, 1983.

[33] LinuxVirtualServer.org. (2010). “Job Scheduling Algorithms in Linux
Virtual Server” [Online]. Available: http://www.linuxvirtualserver.org/
docs/scheduling.html

[34] Metaprotocol Corp. (2011). “UWmeter” [Online]. Available: http://
www.metaprotocol.com/UWmeter/Features.html



Tomoya Enokido (M’02) received the B.E., M.E.,
and Ph.D. degrees in computers and systems engineering from Tokyo Denki University, Tokyo, Japan,
in 1997, 1999, and 2003, respectively.
He worked with the NTT Data Corporation, Tokyo,
and Tokyo Denki University, Tokyo, as a Research
Associate, and joined Rissho University, Tokyo, in
2005. Currently, he is a Full Professor with the
Faculty of Business Administration, Rissho University. His research interests include distributed
systems.
Dr. Enokido is a member of the Information Processing Society of Japan
(IPSJ).


AilixierAikebaier (M’08)receivedthe B.E. degreein
computer science and technology from XinJiang University, Urumqi, China, in 2004; the M.E. degree in
computers and systems engineering from Tokyo
Denki University, Tokyo, Japan, in 2009; and the
Ph.D. degree in computer science from Seikei
University, Tokyo, in 2011.
He is currently with the National Institute of Information and Communications Technology (NICT),
Tokyo. His research interests include distributed systems,trust andreputationsystems, and wirelesssensor
networks.


Makoto Takizawa (M’87) received the B.E. and
M.E. degrees in applied physics, and the D.E. degree
in computer science from Tohoku University, Sendai,
Japan, in 1973, 1975, and 1984, repectively.
He was a Professor with Tokyo Denki University,
Tokyo, Japan, from 1986 to 2008, and with Seikei
University, Tokyo, from 2008 to 2013. He was on the
Board of Governors, from 2003 to 2008. Currently, he
is a Full Professor with Hosei University, Tokyo. His
research interests include distributed systems.
Mr. Takizawa is a Golden Core Member of the
IEEE C OMPUTER S OCIETY, a Fellow of the Information Processing Society of Japan
(IPSJ), and a member of the Association for Computing Machinery (ACM). He
has chaired many international conferences, such as the International Conference
on Distributed Computing Systems (ICDCS, 1998 and 2002). He is the founder
of the IEEE sponsored International Conference on Advanced Information
Networking and Applications (AINA).


