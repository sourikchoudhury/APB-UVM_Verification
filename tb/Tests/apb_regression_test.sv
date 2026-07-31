`ifndef APB_REGRESSION_TEST_SV
`define APB_REGRESSION_TEST_SV

class apb_regression_test extends apb_base_test;

  `uvm_component_utils(apb_regression_test)

  apb_write_sequence       wr_seq;
  apb_read_sequence        rd_seq;
  apb_random_sequence      rand_seq;
  apb_sequential_sequence  seq_seq;
  apb_corner_sequence      corner_seq;
  apb_slave1_sequence      slave1_seq;
  apb_slave2_sequence      slave2_seq;

  function new(string name = "apb_regression_test",
               uvm_component parent = null);
    super.new(name, parent);
  endfunction

  virtual task run_phase(uvm_phase phase);

    phase.raise_objection(this);

    wr_seq      = apb_write_sequence      ::type_id::create("wr_seq");
    rd_seq      = apb_read_sequence       ::type_id::create("rd_seq");
    rand_seq    = apb_random_sequence     ::type_id::create("rand_seq");
    seq_seq     = apb_sequential_sequence ::type_id::create("seq_seq");
    corner_seq  = apb_corner_sequence     ::type_id::create("corner_seq");
    slave1_seq  = apb_slave1_sequence     ::type_id::create("slave1_seq");
    slave2_seq  = apb_slave2_sequence     ::type_id::create("slave2_seq");

    `uvm_info(get_type_name(), "Starting Write Sequence", UVM_LOW)
    wr_seq.start(env.agent.sequencer);

    `uvm_info(get_type_name(), "Starting Read Sequence", UVM_LOW)
    rd_seq.start(env.agent.sequencer);

    `uvm_info(get_type_name(), "Starting Random Sequence", UVM_LOW)
    rand_seq.start(env.agent.sequencer);

    `uvm_info(get_type_name(), "Starting Sequential Sequence", UVM_LOW)
    seq_seq.start(env.agent.sequencer);

    `uvm_info(get_type_name(), "Starting Corner Sequence", UVM_LOW)
    corner_seq.start(env.agent.sequencer);

    `uvm_info(get_type_name(), "Starting Slave1 Sequence", UVM_LOW)
    slave1_seq.start(env.agent.sequencer);

    `uvm_info(get_type_name(), "Starting Slave2 Sequence", UVM_LOW)
    slave2_seq.start(env.agent.sequencer);

    phase.drop_objection(this);

  endtask

endclass

`endif