class generator;
transaction t1;
mailbox mb1;

function new(input mailbox mb1);
this.mb1=mb1;
endfunction

virtual task run;
  
   repeat(10)begin
   t1=new();
   t1.randomize() with {t1.pwrite==1;}; 
   t1.display("gen");
   mb1.put(t1);
   @(e1);
   end 

   repeat(10)begin
   t1=new();
   t1.randomize() with{t1.pwrite==0;  t1.pwdata==0;};
   t1.display("Gen2");
   mb1.put(t1);
   @(e1);
   end
endtask
endclass
