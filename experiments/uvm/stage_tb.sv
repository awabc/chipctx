// A small but real UVM testbench (Accellera UVM library) for the valid/ready stage in stage_dut.sv:
// a driver that waits on in_ready (reactive stimulus, through a virtual interface), a monitor, a
// scoreboard with a reference model, a randomized sequence, and a sink that applies backpressure.
// Seed design for UVM support (docs/uvm-plan.md). Build and run: experiments/uvm/build.sh
`include "uvm_macros.svh"
interface stage_if (input logic clk);
  logic rst, in_valid, in_ready, out_valid, out_ready;
  logic [7:0] in_data; logic [9:0] out_data;
endinterface

package stage_pkg;
  import uvm_pkg::*;
  class item extends uvm_sequence_item;
    rand bit [7:0] data;
    `uvm_object_utils(item)
    function new(string name = "item"); super.new(name); endfunction
  endclass
  class seq extends uvm_sequence #(item);
    `uvm_object_utils(seq)
    function new(string name = "seq"); super.new(name); endfunction
    task body();
      repeat (40) begin item it = item::type_id::create("it"); start_item(it); void'(it.randomize()); finish_item(it); end
    endtask
  endclass
  class driver extends uvm_driver #(item);
    `uvm_component_utils(driver)
    virtual stage_if vif;
    function new(string name, uvm_component parent); super.new(name, parent); endfunction
    task run_phase(uvm_phase phase);
      vif.in_valid <= 0;
      @(negedge vif.rst);
      forever begin
        seq_item_port.get_next_item(req);
        @(posedge vif.clk);
        vif.in_valid <= 1; vif.in_data <= req.data;
        do @(posedge vif.clk); while (!vif.in_ready);
        vif.in_valid <= 0;
        seq_item_port.item_done();
      end
    endtask
  endclass
  class monitor extends uvm_monitor;
    `uvm_component_utils(monitor)
    virtual stage_if vif; uvm_analysis_port #(item) in_ap, out_ap;
    function new(string name, uvm_component parent); super.new(name, parent); in_ap = new("in_ap", this); out_ap = new("out_ap", this); endfunction
    task run_phase(uvm_phase phase);
      forever begin
        @(posedge vif.clk);
        if (vif.in_valid && vif.in_ready) begin item t = new; t.data = vif.in_data; in_ap.write(t); end
        if (vif.out_valid && vif.out_ready) begin item t = new; t.data = vif.out_data[7:0]; out_ap.write(t); end
      end
    endtask
  endclass
  `uvm_analysis_imp_decl(_in)
  `uvm_analysis_imp_decl(_out)
  class scoreboard extends uvm_scoreboard;
    `uvm_component_utils(scoreboard)
    uvm_analysis_imp_in #(item, scoreboard) in_imp; uvm_analysis_imp_out #(item, scoreboard) out_imp;
    bit [7:0] q[$]; int n;
    function new(string name, uvm_component parent); super.new(name, parent); in_imp = new("in_imp", this); out_imp = new("out_imp", this); endfunction
    function void write_in(item t); q.push_back(t.data * 3 + 1); endfunction
    function void write_out(item t);
      bit [7:0] e = q.pop_front(); n++;
      if (t.data != e) `uvm_error("SB", $sformatf("got %0d expected %0d", t.data, e))
    endfunction
  endclass
  class env extends uvm_env;
    `uvm_component_utils(env)
    driver drv; monitor mon; scoreboard sb; uvm_sequencer #(item) sqr;
    function new(string name, uvm_component parent); super.new(name, parent); endfunction
    function void build_phase(uvm_phase phase);
      drv = driver::type_id::create("drv", this); mon = monitor::type_id::create("mon", this);
      sb = scoreboard::type_id::create("sb", this); sqr = new("sqr", this);
      if (!uvm_config_db#(virtual stage_if)::get(this, "", "vif", drv.vif)) `uvm_fatal("ENV", "no vif")
      mon.vif = drv.vif;
    endfunction
    function void connect_phase(uvm_phase phase);
      drv.seq_item_port.connect(sqr.seq_item_export); mon.in_ap.connect(sb.in_imp); mon.out_ap.connect(sb.out_imp);
    endfunction
  endclass
  class test extends uvm_test;
    `uvm_component_utils(test)
    env e;
    function new(string name, uvm_component parent); super.new(name, parent); endfunction
    function void build_phase(uvm_phase phase); e = env::type_id::create("e", this); endfunction
    task run_phase(uvm_phase phase);
      seq s = seq::type_id::create("s");
      phase.raise_objection(this); s.start(e.sqr); repeat (20) @(posedge e.drv.vif.clk); phase.drop_objection(this);
    endtask
  endclass
endpackage

module tb;
  import uvm_pkg::*;
  logic clk = 0;
  always #5 clk = ~clk;
  stage_if vif (clk);
  stage dut (.clk, .rst(vif.rst), .in_valid(vif.in_valid), .in_data(vif.in_data), .in_ready(vif.in_ready),
             .out_valid(vif.out_valid), .out_data(vif.out_data), .out_ready(vif.out_ready));
  // a sink that applies backpressure: ready on 2 of every 3 cycles
  logic [1:0] ph = 0;
  always @(posedge clk) ph <= ph == 2 ? 0 : ph + 1;
  assign vif.out_ready = ph != 2;
  initial begin
    vif.rst = 1; repeat (3) @(posedge clk); vif.rst <= 0;
  end
  initial begin
    string f;
    if (!$value$plusargs("vcd=%s", f)) f = "stage.vcd";
    $dumpfile(f); $dumpvars(0, tb);
    uvm_config_db#(virtual stage_if)::set(null, "*", "vif", vif);
    run_test("test");
  end
endmodule
