`ifndef APB_WRITE_TEST_SV
`define APB_WRITE_TEST_SV

//------------------------------------------------------------
// APB Write Test
//------------------------------------------------------------

class apb_write_test extends apb_base_test;

    `uvm_component_utils(apb_write_test)

    //--------------------------------------------------------
    // Sequence
    //--------------------------------------------------------

    apb_write_sequence wr_seq;

    //--------------------------------------------------------
    // Constructor
    //--------------------------------------------------------

    function new(string name = "apb_write_test",
                 uvm_component parent = null);

        super.new(name, parent);

    endfunction

    //--------------------------------------------------------
    // Run Phase
    //--------------------------------------------------------

    task run_phase(uvm_phase phase);

        super.run_phase(phase);

        phase.raise_objection(this);

        `uvm_info(get_type_name(),
                  "Starting APB Write Test",
                  UVM_LOW)

        wr_seq = apb_write_sequence::type_id::create("wr_seq");

        wr_seq.start(env.agent.sequencer);

        `uvm_info(get_type_name(),
                  "APB Write Test Completed",
                  UVM_LOW)

        phase.drop_objection(this);

    endtask

endclass

`endif