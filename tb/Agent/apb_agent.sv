`ifndef APB_AGENT_SV
`define APB_AGENT_SV

//------------------------------------------------------------
// APB Agent
//------------------------------------------------------------

class apb_agent extends uvm_agent;

    //--------------------------------------------------------
    // Factory Registration
    //--------------------------------------------------------

    `uvm_component_utils(apb_agent)

    //--------------------------------------------------------
    // Components
    //--------------------------------------------------------

    apb_sequencer sequencer;
    apb_driver    driver;
    apb_monitor   monitor;

    //--------------------------------------------------------
    // Constructor
    //--------------------------------------------------------

    function new(string name = "apb_agent",
                 uvm_component parent = null);

        super.new(name, parent);

    endfunction

    //--------------------------------------------------------
    // Build Phase
    //--------------------------------------------------------

    function void build_phase(uvm_phase phase);

        super.build_phase(phase);

        //----------------------------------------------------
        // Always Create Monitor
        //----------------------------------------------------

        monitor = apb_monitor::type_id::create(
                        "monitor", this);

        //----------------------------------------------------
        // Create Driver & Sequencer Only if ACTIVE
        //----------------------------------------------------

        if(get_is_active() == UVM_ACTIVE)
        begin

            sequencer = apb_sequencer::type_id::create(
                            "sequencer", this);

            driver = apb_driver::type_id::create(
                         "driver", this);

        end

    endfunction

    //--------------------------------------------------------
    // Connect Phase
    //--------------------------------------------------------

    function void connect_phase(uvm_phase phase);

        super.connect_phase(phase);

        if(get_is_active() == UVM_ACTIVE)
        begin

            driver.seq_item_port.connect(
                sequencer.seq_item_export);

        end

    endfunction

endclass

`endif