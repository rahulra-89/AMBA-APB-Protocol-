//`include "/home/dvft1211/apb_sv_proj/rtl/apb_slave_design.sv"
//`include "/home/dvft1211/apb_sv_proj/env/apb_interface.sv"
/*`include "/home/dvft1211/apb_sv_proj/env/apb_transaction.sv"
`include "/home/dvft1211/apb_sv_proj/env/apb_generator.sv"
`include "/home/dvft1211/apb_sv_proj/env/apb_driver.sv"
`include "/home/dvft1211/apb_sv_proj/env/apb_monitor.sv"
`include "/home/dvft1211/apb_sv_proj/env/apb_scoreboard.sv"
`include "/home/dvft1211/apb_sv_proj/env/apb_env.sv"
`include "/home/dvft1211/apb_sv_proj/test/apb_test.sv"*/
//`include "/home/dvft1211/apb_sv_proj/test/apb_pkg.sv"
//`include "/home/dvft1211/apb_sv_proj/test/apb_reset_test.sv"

import apb_pkg::*;

module top;
//bit pclk,presetn;
apb_interface vif();//pclk,presetn);
test t1;
apb_slave inst(vif);
always #10 vif.pclk=~vif.pclk;

initial begin
vif.pclk=0;
t1=new(vif);
t1.run();
#2500;
$finish;
end
endmodule
