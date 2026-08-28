`include "/home/dvft1211/apb_sv_proj/test/apb_read_write.sv"
`include "/home/dvft1211/apb_sv_proj/test/apb_write_test.sv"
`include "/home/dvft1211/apb_sv_proj/test/apb_read_test.sv"
`include "/home/dvft1211/apb_sv_proj/test/apb_slverr_test.sv"

`include "/home/dvft1211/apb_sv_proj/test/apb_0_write_read.sv"
`include "/home/dvft1211/apb_sv_proj/test/apb_0_write_test.sv"
`include "/home/dvft1211/apb_sv_proj/test/apb_0_read_test.sv"
`include "/home/dvft1211/apb_sv_proj/test/apb_0_slverr_test.sv"
`include "/home/dvft1211/apb_sv_proj/test/apb_reset_test.sv"
`include "/home/dvft1211/apb_sv_proj/test/apb_0_reset_test.sv"
class test;

apb_write_read_test wr;
apb_write_test w;
apb_read_test r;
apb_slverr_test se;

apb_0_write_read_test wr1;
apb_0_write_test w1;
apb_0_read_test r1;
apb_0_slverr_test se1;

apb_0_reset_test reset_wr1;
apb_reset_test reset_wr;

environment e1;
virtual apb_interface vif;

function new(input virtual apb_interface vif);
this.vif=vif;
endfunction

task run;
e1=new(vif);
if($test$plusargs("apb_write_read_test")) begin
wr=new(e1.mb1);
e1.g1=wr;
e1.run();
end

 if($test$plusargs("apb_write_test")) begin
w=new(e1.mb1);
e1.g1=w;
e1.run();
end

 if($test$plusargs("apb_read_test")) begin
r=new(e1.mb1);
e1.g1=r;
e1.run();
end

 if($test$plusargs("apb_slverr_test")) begin
se=new(e1.mb1);
e1.g1=se;
e1.run();
end

 if($test$plusargs("apb_0_write_read_test")) begin
wr1=new(e1.mb1);
e1.g1=wr1;
e1.run();
end


 if($test$plusargs("apb_0_write_test")) begin
w1=new(e1.mb1);
e1.g1=w1;
e1.run();
end

 if($test$plusargs("apb_0_read_test")) begin
r1=new(e1.mb1);
e1.g1=r1;
e1.run();
end

 if($test$plusargs("apb_0_slverr_test")) begin
se1=new(e1.mb1);
e1.g1=se1;
e1.run();
end

 if($test$plusargs("apb_reset_test")) begin
reset_wr=new(e1.mb1);
e1.g1=reset_wr;
fork
e1.run();
e1.d1.reset_test();
join_none;
end

 if($test$plusargs("apb_0_reset_test")) begin
reset_wr1=new(e1.mb1);
e1.g1=reset_wr1;
fork
e1.run();
e1.d1.reset_test();
join_none;
end


endtask
endclass
