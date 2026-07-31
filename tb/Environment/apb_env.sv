`ifndef APB_ENV_SV
`define APB_ENV_SV

//------------------------------------------------------------
// APB Environment
//------------------------------------------------------------

class apb_env extends uvm_env;

    //--------------------------------------------------------
    // Factory Registration
    //--------------------------------------------------------

    `uvm_component_utils(apb_env)

    //--------------------------------------------------------
    // Components
    //--------------------------------------------------------

    apb_agent       agent;
    apb_scoreboard  scoreboard;
    apb_coverage    coverage;

    //--------------------------------------------------------
    // Constructor
    //--------------------------------------------------------

    function new(string name = "apb_env",
                 uvm_component parent = null);

        super.new(name, parent);

    endfunction

    //--------------------------------------------------------
    // Build Phase
    //--------------------------------------------------------

    function void build_phase(uvm_phase phase);

        super.build_phase(phase);

        agent = apb_agent::type_id::create(
                    "agent", this);

        scoreboard = apb_scoreboard::type_id::create(
                         "scoreboard", this);

        coverage = apb_coverage::type_id::create(
                       "coverage", this);

    endfunction

    //--------------------------------------------------------
    // Connect Phase
    //--------------------------------------------------------

    function void connect_phase(uvm_phase phase);

        super.connect_phase(phase);

        //----------------------------------------------------
        // Monitor → Scoreboard
        //----------------------------------------------------

        agent.monitor.ap.connect(
            scoreboard.analysis_export);

        //----------------------------------------------------
        // Monitor → Coverage
        //----------------------------------------------------

        agent.monitor.ap.connect(
            coverage.analysis_export);

    endfunction

endclass

`endif