class scoreboard;

transaction t1;
mailbox mb2;
bit[31:0] mem[0:256];
bit [31:0]exp_data;
virtual apb_interface vif;

function new(input mailbox mb2,virtual apb_interface vif);
this.mb2=mb2;
this.vif=vif;
apb_cov1=new();
endfunction

covergroup apb_cov1;
   CP1 : coverpoint t1.paddr  {bins a1={[0:127]};bins a2={32'hFFFF_FFFF};}
   CP2 : coverpoint t1.pwdata {bins w1={[0:255]};}
   CP3 : coverpoint t1.prdata {bins r1={[0:255]};}
   CP4 : coverpoint t1.psel   {bins psel_1={1};ignore_bins psel_0={0};}
   CP5 : coverpoint t1.pwrite {bins pwrite_1={1}; bins pwrite_0={0};}
   CP6 : coverpoint t1.pslverr{bins pslverr_1={1}; bins pslverr_0={0};}
   CP2_X_CP5 : cross CP2, CP5;
   CP3_X_CP5 : cross CP3, CP5;
endgroup


task run();
   forever begin
   if(vif.presetn==1'b0)begin
      foreach(mem[i]) mem[i]=i;
       @(posedge vif.pclk);end
   else begin
   mb2.get(t1);
   apb_cov1.sample();
   t1.display("Sco");
   //->e1;
   $display("=======================");
   ->e1;
   if(t1.pwrite)
      mem[t1.paddr]=t1.pwdata;
   else begin 
      exp_data=mem[t1.paddr];
      compare();  end
   end
  end
endtask

task compare();
if(exp_data==t1.prdata)
   $display("Pass => actual %h==%h expected",t1.prdata,exp_data);
else
   $display("Fail => actual %h==%h expected",t1.prdata,exp_data);
    if(t1.paddr==32'hFFFF_FFFF)begin
      if(t1.pslverr)
         $display("slverr is paass");
       else
         $display("slverr is fail");
    end

endtask
endclass
