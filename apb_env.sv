class environment;

generator g1;
driver d1;
monitor m1;
scoreboard sb;
mailbox mb1; //gen -> drv
mailbox mb2; //mon -> sb

virtual apb_interface vif;

function new(input virtual apb_interface vif);
this.vif=vif;
mb1=new();
mb2=new();
g1=new(mb1);
d1=new(mb1,vif);
m1=new(vif,mb2);
sb=new(mb2,vif);
$display("env is created");
endfunction

task run;
   fork
   g1.run();
   d1.run();
   m1.run();
   sb.run();
   join_none
endtask
endclass

