v {xschem version=3.4.7 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
N -100 160 -100 190 {lab=GND}
N -100 70 -100 100 {lab=VDD}
N -10 160 -10 190 {lab=GND}
N -10 70 -10 100 {lab=VSS}
N 130 -60 130 -10 {lab=#net1}
N 100 20 130 20 {lab=VSS}
N 100 20 100 50 {lab=VSS}
N 100 50 130 50 {lab=VSS}
N 130 50 130 100 {lab=VSS}
N 130 -160 130 -120 {lab=VDD}
N 170 -30 170 20 {lab=#net1}
N 130 -30 170 -30 {lab=#net1}
N 170 20 250 20 {lab=#net1}
N 290 20 310 20 {lab=VSS}
N 310 20 310 50 {lab=VSS}
N 290 50 310 50 {lab=VSS}
N 290 50 290 90 {lab=VSS}
N 290 90 290 100 {lab=VSS}
N 290 -40 290 -10 {lab=#net2}
N 290 -120 290 -100 {lab=#net3}
N 290 -190 290 -180 {lab=VDD}
N 130 -190 130 -160 {lab=VDD}
C {vsource.sym} -100 130 0 0 {name=V2 value=VDD savecurrent=false}
C {code.sym} -510 -40 0 0 {name="Corner: tt" only_toplevel=false value="

.lib /foss/pdks/sky130A/libs.tech/ngspice/sky130.lib.spice tt

"}
C {code.sym} -300 -40 0 0 {name=NGSPICE only_toplevel=false value="

.param VDD = 3
.param VSS = 0 
.param I_ref = 1m
.param Vout = 0

.control
op
dc V3 0 3 0.01
plot i(Vmeas)
.endc

"}
C {lab_pin.sym} -100 70 0 0 {name=p1 sig_type=std_logic lab=VDD}
C {sky130_fd_pr/nfet_01v8.sym} 150 20 0 1 {name=M1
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
C {isource.sym} 130 -90 0 0 {name=I0 value=I_ref}
C {gnd.sym} -100 190 0 0 {name=l1 lab=GND}
C {vsource.sym} -10 130 0 0 {name=V1 value=VSS savecurrent=false}
C {gnd.sym} -10 190 0 0 {name=l2 lab=GND}
C {lab_pin.sym} -10 70 0 0 {name=p2 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 130 100 0 0 {name=p3 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 130 -190 0 0 {name=p4 sig_type=std_logic lab=VDD}
C {sky130_fd_pr/nfet_01v8.sym} 270 20 0 0 {name=M2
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
C {lab_pin.sym} 290 -190 0 0 {name=p5 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 290 100 0 0 {name=p6 sig_type=std_logic lab=VSS}
C {ammeter.sym} 290 -150 0 0 {name=Vmeas savecurrent=true spice_ignore=0}
C {vsource.sym} 290 -70 0 0 {name=V3 value=Vout savecurrent=false}
