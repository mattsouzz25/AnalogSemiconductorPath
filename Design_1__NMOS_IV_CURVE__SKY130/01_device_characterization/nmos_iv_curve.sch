v {xschem version=3.4.7 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
N 120 -40 120 30 {lab=GND}
N -40 -0 -40 30 {lab=GND}
N -40 30 120 30 {lab=GND}
N -40 -70 80 -70 {lab=#net1}
N -40 -70 -40 -60 {lab=#net1}
N 330 -140 330 -90 {lab=#net2}
N 120 -140 330 -140 {lab=#net2}
N 120 -140 120 -100 {lab=#net2}
N 120 -70 140 -70 {lab=GND}
N 120 30 330 30 {lab=GND}
N 330 -30 330 30 {lab=GND}
N 140 -70 140 -40 {lab=GND}
N 120 -40 140 -40 {lab=GND}
C {sky130_fd_pr/nfet_01v8.sym} 100 -70 0 0 {name=M1
W=1
L=0.15
nf=1 
mult=1
ad="'int((nf+1)/2) * W/nf * 0.29'" 
pd="'2*int((nf+1)/2) * (W/nf + 0.29)'"
as="'int((nf+2)/2) * W/nf * 0.29'" 
ps="'2*int((nf+2)/2) * (W/nf + 0.29)'"
nrd="'0.29 / W'" nrs="'0.29 / W'"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {vsource.sym} 330 -60 0 0 {name=V1 value= "0.9" savecurrent=false}
C {vsource.sym} -40 -30 0 0 {name=V2 value=0 savecurrent=false}
C {gnd.sym} 120 30 0 0 {name=l1 lab=GND}
C {code.sym} -220 -70 0 0 {name=spice only_toplevel=false value="

.lib /foss/pdks/sky130A/libs.tech/ngspice/sky130.lib.spice tt

.control
	dc V2 0 3 .01
	plot -i(V1)

.endc

.save all
"}
