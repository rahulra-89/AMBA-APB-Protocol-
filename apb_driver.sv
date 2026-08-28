class driver;

transaction t1;
mailbox mb1;

virtual apb_interface vif;

function new(input mailbox mb1,input virtual apb_interface vif);
this.mb1=mb1;
this.vif=vif;
endfunction

task run;
    initial_reset();
    forever begin
   mb1.get(t1);
   t1.display("Drv");
      
      @(vif.cb_drv)
      vif.psel<=0;
      vif.penable<=0;

    @(vif.cb_drv)
    vif.psel    <= 1'b1;
    vif.penable <= 1'b0;
    vif.paddr   <= t1.paddr;  //setup state
    vif.pwdata  <= t1.pwdata;
    vif.pwrite  <= t1.pwrite;
     
   @(vif.cb_drv)
   vif.psel    <= 1'b1;    //acess state
   vif.penable <= 1'b1;

   if($test$plusargs("zerowaitstate"))begin continue; end
   else begin wait(vif.cb_drv.pready);end
end
endtask

task initial_reset();
      vif.presetn=1'b0;
   #40
   vif.presetn=1'b1;
endtask

task reset_test();
   fork
   #900 vif.presetn=1'b0;
   #950 vif.presetn=1'b1;
   join
 endtask
endclass

