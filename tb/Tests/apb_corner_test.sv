`ifndef APB_CORNER_TEST_SV
`define APB_CORNER_TEST_SV

//------------------------------------------------------------
// APB Corner Test
//------------------------------------------------------------

class apb_corner_test extends apb_base_test;

    `uvm_component_utils(apb_corner_test)

    //--------------------------------------------------------
    // Sequence
    //--------------------------------------------------------

    apb_corner_sequence corner_seq;

    //--------------------------------------------------------
    // Constructor
    //--------------------------------------------------------

    function new(string name = "apb_corner_test",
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
                  "Starting APB Corner Test",
                  UVM_LOW)

        corner_seq = apb_corner_sequence::type_id::create("corner_seq");

        corner_seq.start(env.agent.sequencer);

        `uvm_info(get_type_name(),
                  "APB Corner Test Completed",
                  UVM_LOW)

        phase.drop_objection(this);

    endtask

endclass

`endif