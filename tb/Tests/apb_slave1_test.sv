`ifndef APB_SLAVE1_TEST_SV
`define APB_SLAVE1_TEST_SV

class apb_slave1_test extends apb_base_test;

  `uvm_component_utils(apb_slave1_test)

  apb_slave1_sequence slave1_seq;

  function new(string name = "apb_slave1_test",
               uvm_component parent = null);
    super.new(name, parent);
  endfunction

  virtual task run_phase(uvm_phase phase);

    phase.raise_objection(this);

    slave1_seq = apb_slave1_sequence::type_id::create("slave1_seq");

    slave1_seq.start(env.agent.sequencer);

    phase.drop_objection(this);

  endtask

endclass

`endif