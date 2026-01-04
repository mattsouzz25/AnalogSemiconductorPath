v {xschem version=3.4.7 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
N 270 600 270 630 {lab=GND}
N 270 510 270 540 {lab=VDD}
N 360 600 360 630 {lab=GND}
N 360 510 360 540 {lab=VSS}
N 500 380 500 430 {lab=#net1}
N 470 460 500 460 {lab=VSS}
N 470 460 470 490 {lab=VSS}
N 470 490 500 490 {lab=VSS}
N 500 490 500 540 {lab=VSS}
N 500 280 500 320 {lab=VDD}
N 540 410 540 460 {lab=#net1}
N 500 410 540 410 {lab=#net1}
N 540 460 620 460 {lab=#net1}
N 660 460 680 460 {lab=VSS}
N 680 460 680 490 {lab=VSS}
N 660 490 680 490 {lab=VSS}
N 660 490 660 530 {lab=VSS}
N 660 530 660 540 {lab=VSS}
N 660 400 660 430 {lab=vx}
N 660 320 660 340 {lab=#net2}
N 660 250 660 260 {lab=#net3}
N 500 250 500 280 {lab=VDD}
N 660 150 660 190 {lab=VDD}
N 290 380 290 410 {lab=GND}
N 290 290 290 320 {lab=Vb}
N 600 370 620 370 {lab=Vb}
N 600 340 600 370 {lab=Vb}
N 660 370 670 370 {lab=vx}
N 660 400 700 400 {lab=vx}
N 700 370 700 400 {lab=vx}
N 670 370 700 370 {lab=vx}
N 660 420 790 420 {lab=vx}
C {vsource.sym} 270 570 0 0 {name=V2 value=VDD savecurrent=false}
C {code.sym} -140 400 0 0 {name="Corner: tt" only_toplevel=false value="

.lib /foss/pdks/sky130A/libs.tech/ngspice/sky130.lib.spice tt

"}
C {code.sym} 70 400 0 0 {name=NGSPICE only_toplevel=false value="

.param VDD = 3
.param VSS = 0 
.param I_ref = 1m
.param Vout = 0

.control
op
dc V3 0 3 0.01
plot i(Vmeas)
.endc
.save all

"}
C {lab_pin.sym} 270 510 0 0 {name=p1 sig_type=std_logic lab=VDD}
C {sky130_fd_pr/nfet_01v8.sym} 520 460 0 1 {name=M1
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
C {isource.sym} 500 350 0 0 {name=I0 value=I_ref}
C {gnd.sym} 270 630 0 0 {name=l1 lab=GND}
C {vsource.sym} 360 570 0 0 {name=V1 value=VSS savecurrent=false}
C {gnd.sym} 360 630 0 0 {name=l2 lab=GND}
C {lab_pin.sym} 360 510 0 0 {name=p2 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 500 540 0 0 {name=p3 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 500 250 0 0 {name=p4 sig_type=std_logic lab=VDD}
C {sky130_fd_pr/nfet_01v8.sym} 640 460 0 0 {name=M2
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
C {lab_pin.sym} 660 150 0 0 {name=p5 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 660 540 0 0 {name=p6 sig_type=std_logic lab=VSS}
C {ammeter.sym} 660 290 0 0 {name=Vmeas savecurrent=true spice_ignore=0}
C {vsource.sym} 660 220 0 0 {name=V3 value=Vout savecurrent=false}
C {sky130_fd_pr/nfet_01v8.sym} 640 370 0 0 {name=M3
W=10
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
C {vsource.sym} 290 350 0 0 {name=V4 value=4 savecurrent=false}
C {lab_pin.sym} 290 290 0 0 {name=p7 sig_type=std_logic lab=Vb}
C {gnd.sym} 290 410 0 0 {name=l3 lab=GND}
C {lab_pin.sym} 600 340 0 0 {name=p8 sig_type=std_logic lab=Vb}
C {lab_pin.sym} 790 420 0 1 {name=p9 sig_type=std_logic lab=vx
}
