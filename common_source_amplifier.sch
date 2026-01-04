v {xschem version=3.4.7 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
N 270 420 270 450 {lab=GND}
N 270 330 270 360 {lab=VDD}
N 360 420 360 450 {lab=GND}
N 360 330 360 360 {lab=VSS}
N 500 200 500 250 {lab=vd}
N 470 280 500 280 {lab=VSS}
N 470 280 470 310 {lab=VSS}
N 470 310 500 310 {lab=VSS}
N 500 310 500 360 {lab=VSS}
N 500 100 500 140 {lab=VDD}
N 540 280 620 280 {lab=vin}
N 500 70 500 100 {lab=VDD}
N 700 280 700 290 {lab=vin}
N 620 280 700 280 {lab=vin}
N 700 350 700 390 {lab=VSS}
N 500 230 640 230 {lab=vd}
N 700 290 770 290 {lab=vin}
C {vsource.sym} 270 390 0 0 {name=V2 value=VDD savecurrent=false}
C {code.sym} -140 220 0 0 {name="Corner: tt" only_toplevel=false value="

.lib /foss/pdks/sky130A/libs.tech/ngspice/sky130.lib.spice tt

"}
C {code.sym} 70 220 0 0 {name=NGSPICE only_toplevel=false value="

.param VDD = 3
.param VSS = 0 
.param I_ref = 1m
.param Vout = 0

.control
op
tran 10u 50m

plot v(vd) v(vin)

.endc
.save all
"}
C {lab_pin.sym} 270 330 0 0 {name=p1 sig_type=std_logic lab=VDD}
C {sky130_fd_pr/nfet_01v8.sym} 520 280 0 1 {name=M1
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
C {gnd.sym} 270 450 0 0 {name=l1 lab=GND}
C {vsource.sym} 360 390 0 0 {name=V1 value=VSS savecurrent=false}
C {gnd.sym} 360 450 0 0 {name=l2 lab=GND}
C {lab_pin.sym} 360 330 0 0 {name=p2 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 500 360 0 0 {name=p3 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 500 70 0 0 {name=p4 sig_type=std_logic lab=VDD}
C {vsource.sym} 700 320 0 0 {name=V3 value="dc 1.3  sin (1.9 0.1 100)" savecurrent=false}
C {lab_pin.sym} 700 390 0 0 {name=p5 sig_type=std_logic lab=VSS}
C {sky130_fd_pr/res_generic_l1.sym} 500 170 0 0 {name=R1
W=1
L=500
model=res_generic_l1
mult=1}
C {lab_pin.sym} 640 230 0 0 {name=p6 sig_type=std_logic lab=vd}
C {lab_pin.sym} 770 290 0 0 {name=p7 sig_type=std_logic lab=vin}
