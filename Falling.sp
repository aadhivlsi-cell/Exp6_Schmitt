* exp6_schmitt (esim netlist via kicad-cli kicadxml)
.include lm_741.sub
r1 vp vout 150k
r2 vin vp 6.8k
r3 0 vn 6.8k
r4 vout 0 100k
xu1 unconnected__u1_null1_pad1 vn vp vee unconnected__u1_null2_pad5 vout vcc unconnected__u1_nc_pad8 lm_741
v1 vin 0 dc 0
v2 vcc 0 12v
v3 vee 0 -12v
.option reltol=1e-5
.save v(vin) v(vout) i(v1)
.dc v1 1 -1 -0.0001
.control
run
set wr_singlescale
set wr_vecnames
wrdata Falling.txt v(vin) v(vout)
.endc
.end
