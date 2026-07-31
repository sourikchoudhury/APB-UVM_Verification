`ifndef APB_SLAVE2_TEST_SV
`define APB_SLAVE2_TEST_SV

class apb_slave2_test extends apb_base_test;

  `uvm_component_utils(apb_slave2_test)

  apb_slave2_sequence slave2_seq;

  function new(string name = "apb_slave2_test",
               uvm_component parent = null);
    super.new(name, parent);
  endfunction

  virtual task run_phase(uvm_phase phase);

    phase.raise_objection(this);

    slave2_seq = apb_slave2_sequence::type_id::create("slave2_seq");

    slave2_seq.start(env.agent.sequencer);

    phase.drop_objection(this);

  endtask

endclass

`endif