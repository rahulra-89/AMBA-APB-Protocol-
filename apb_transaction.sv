class transaction;

rand bit [31:0]paddr;
rand bit [31:0]pwdata;
rand bit  pwrite;
bit psel;
bit penable;
bit [31:0]prdata;
bit pready;
bit pslverr;

//constraint paddr_sl { paddr inside {'hFFFF_FFFF};};

constraint paddr_not {!paddr inside {'h0,'h4,'h8,'hc};}
constraint paddr_yes {soft paddr inside {11,'hff,'h5A,'hA5,'hA0,'h0A,'hAC,'hBD,'hFA,'h55,'hFE,'hEF,'h05,'hAB};}
constraint pwdata_yes {soft pwdata inside {'hAAAA_AAAA,'h5555_5555,'hAAAA_5555,'h5555_AAAA,'h5A5A_5A5A,'hA5A5_A5A5,'hFFFF_FFFF,'hff,'hAA,'h55};}
//constraint pwdata_yes{soft pwdata inside {[32'h00:32'hFF]};}

function void display(input string name);
$display("[%0s] pwrite=%0b paddr=%0d pwdata=%0d prdata=%0d pready=%0d pslverr=%0d",name,pwrite,paddr,pwdata,prdata,pready,pslverr);
endfunction

endclass
