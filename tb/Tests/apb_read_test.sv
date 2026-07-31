`ifndef APB_READ_TEST_SV
`define APB_READ_TEST_SV

//------------------------------------------------------------
// APB Read Test
//------------------------------------------------------------

class apb_read_test extends apb_base_test;

    `uvm_component_utils(apb_read_test)

    //--------------------------------------------------------
    // Sequence
    //--------------------------------------------------------

    apb_read_sequence rd_seq;

    //--------------------------------------------------------
    // Constructor
    //--------------------------------------------------------

    function new(string name = "apb_read_test",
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
                  "Starting APB Read Test",
                  UVM_LOW)

        rd_seq = apb_read_sequence::type_id::create("rd_seq");

        rd_seq.start(env.agent.sequencer);

        `uvm_info(get_type_name(),
                  "APB Read Test Completed",
                  UVM_LOW)

        phase.drop_objection(this);

    endtask

endclass

`endif