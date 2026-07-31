`ifndef APB_BASE_TEST_SV
`define APB_BASE_TEST_SV

//------------------------------------------------------------
// APB Base Test
//------------------------------------------------------------

class apb_base_test extends uvm_test;

    //--------------------------------------------------------
    // Factory Registration
    //--------------------------------------------------------

    `uvm_component_utils(apb_base_test)

    //--------------------------------------------------------
    // Environment
    //--------------------------------------------------------

    apb_env env;

    //--------------------------------------------------------
    // Constructor
    //--------------------------------------------------------

    function new(string name = "apb_base_test",
                 uvm_component parent = null);
        super.new(name, parent);
    endfunction

    //--------------------------------------------------------
    // Build Phase
    //--------------------------------------------------------

    function void build_phase(uvm_phase phase);

        super.build_phase(phase);

        env = apb_env::type_id::create("env", this);

    endfunction

    //--------------------------------------------------------
    // Connect Phase
    //--------------------------------------------------------

    function void connect_phase(uvm_phase phase);

        super.connect_phase(phase);

    endfunction

    //--------------------------------------------------------
    // End of Elaboration
    //--------------------------------------------------------

    function void end_of_elaboration_phase(uvm_phase phase);

        super.end_of_elaboration_phase(phase);

        `uvm_info(get_type_name(),
                  "Printing UVM Topology...",
                  UVM_LOW)

        uvm_top.print_topology();

    endfunction

    //--------------------------------------------------------
    // Start of Simulation
    //--------------------------------------------------------

    function void start_of_simulation_phase(uvm_phase phase);

        super.start_of_simulation_phase(phase);

        `uvm_info(get_type_name(),
                  "Starting APB UVM Simulation",
                  UVM_LOW)

    endfunction

    //--------------------------------------------------------
    // Run Phase
    //--------------------------------------------------------

    task run_phase(uvm_phase phase);

        super.run_phase(phase);

        // Intentionally left empty.
        // Derived tests will start sequences and manage objections.

    endtask

    //--------------------------------------------------------
    // Report Phase
    //--------------------------------------------------------

    function void report_phase(uvm_phase phase);

        super.report_phase(phase);

        `uvm_info(get_type_name(),
                  "APB Base Test Completed",
                  UVM_LOW)

    endfunction

endclass

`endif