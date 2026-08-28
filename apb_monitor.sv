class monitor;

transaction t1;
mailbox mb2;
virtual apb_interface vif;

function new(input virtual apb_interface vif , input mailbox mb2);
this.mb2=mb2;
this.vif=vif;
endfunction

task run;
   forever begin
      t1=new();
      @(vif.cb_mon);

      if((vif.cb_mon.psel)&&(!vif.cb_mon.penable))begin   //check for setup state
      @(vif.cb_mon);

      if(vif.cb_mon.psel && vif.cb_mon.penable)begin     //move to access state

      if($test$plusargs("zerowaitstate"))begin 
         t1.paddr    =  vif.paddr;
         t1.pwdata   =  vif.pwdata;
         t1.pwrite   =  vif.pwrite;
         t1.psel     =  vif.psel;
         t1.penable  =  vif.penable;
         t1.prdata   =  vif.prdata;
         t1.pready   =  vif.pready;
         t1.pslverr  =  vif.pslverr;  
        end
      else begin wait(vif.cb_mon.pready);
         t1.paddr    =  vif.paddr;
         t1.pwdata   =  vif.pwdata;
         t1.pwrite   =  vif.pwrite;
         t1.psel     =  vif.psel;
         t1.penable  =  vif.penable;
         t1.prdata   =  vif.prdata;
         t1.pready   =  vif.pready;
         t1.pslverr  =  vif.pslverr;
       end
         t1.display("MON");
         mb2.put(t1);
   end
end
end
endtask
endclass
