`ifndef APB_SEQUENTIAL_TEST_SV
`define APB_SEQUENTIAL_TEST_SV

//------------------------------------------------------------
// APB Sequential Test
//------------------------------------------------------------

class apb_sequential_test extends apb_base_test;

    `uvm_component_utils(apb_sequential_test)

    //--------------------------------------------------------
    // Sequence
    //--------------------------------------------------------

    apb_sequential_sequence seq_seq;

    //--------------------------------------------------------
    // Constructor
    //--------------------------------------------------------

    function new(string name = "apb_sequential_test",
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
                  "Starting APB Sequential Test",
                  UVM_LOW)

        seq_seq = apb_sequential_sequence::type_id::create("seq_seq");

        seq_seq.start(env.agent.sequencer);

        `uvm_info(get_type_name(),
                  "APB Sequential Test Completed",
                  UVM_LOW)

        phase.drop_objection(this);

    endtask

endclass

`endif