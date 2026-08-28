interface apb_interface();//input bit pclk,presetn);
logic pclk;
logic presetn;
logic [31:0]paddr;
logic       psel;
logic       penable;
logic       pwrite;
logic [31:0]pwdata;
logic       pready;
logic [31:0]prdata;
logic       pslverr;

clocking cb_drv @(posedge pclk);
   input pready,pslverr,prdata;
   output paddr,pwrite,psel,penable,pwdata;
endclocking

clocking cb_mon @(posedge pclk);
   input paddr,pwrite,psel,penable,pwdata,pready,prdata,pslverr;
endclocking

modport master(clocking cb_drv);
modport slave(clocking cb_mon);
/*
property pready_check;
   @(posedge pclk)
    $rose(psel) ##1 penable |-> ##[1:5]pready;
endproperty

assertion_check : assert property (pready_check)
                     $display("assertion pass");
                  else
                     $display(" assertion fail");
*/
endinterface
