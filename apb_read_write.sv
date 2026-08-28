class apb_write_read_test extends generator;

function new(input mailbox mb1);
super.new(mb1);
endfunction

task run;
  
   repeat(10)begin
   t1=new();
   t1.randomize() with {t1.pwrite==1;
                        paddr inside {[0:127]};
                        pwdata inside {[0:255]};};
   t1.display("gen");
   mb1.put(t1);
   @(e1);
   end 

   repeat(10)begin
   t1=new();
   t1.randomize() with{t1.pwrite==0;};
   t1.display("Gen2");
   mb1.put(t1);
   @(e1);
   end
endtask
endclass
