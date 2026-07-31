`ifndef APB_RANDOM_TEST_SV
`define APB_RANDOM_TEST_SV

//------------------------------------------------------------
// APB Random Test
//------------------------------------------------------------

class apb_random_test extends apb_base_test;

    `uvm_component_utils(apb_random_test)

    //--------------------------------------------------------
    // Sequence
    //--------------------------------------------------------

    apb_random_sequence rand_seq;

    //--------------------------------------------------------
    // Constructor
    //--------------------------------------------------------

    function new(string name = "apb_random_test",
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
                  "Starting APB Random Test",
                  UVM_LOW)

        rand_seq = apb_random_sequence::type_id::create("rand_seq");

        rand_seq.start(env.agent.sequencer);

        `uvm_info(get_type_name(),
                  "APB Random Test Completed",
                  UVM_LOW)

        phase.drop_objection(this);

    endtask

endclass

`endif