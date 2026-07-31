`ifndef APB_PKG_SV
`define APB_PKG_SV

//------------------------------------------------------------
// APB UVM Package
//------------------------------------------------------------

package apb_pkg;

    // Import UVM package
    import uvm_pkg::*;

    //--------------------------------------------------------
    // Transaction
    //--------------------------------------------------------

    `include "apb_transaction.sv"

    //--------------------------------------------------------
    // Sequencer
    //--------------------------------------------------------

    `include "apb_sequencer.sv"

    //--------------------------------------------------------
    // Driver
    //--------------------------------------------------------

    `include "apb_driver.sv"

    //--------------------------------------------------------
    // Monitor
    //--------------------------------------------------------

    `include "apb_monitor.sv"

    //--------------------------------------------------------
    // Agent
    //--------------------------------------------------------

    `include "apb_agent.sv"

    //--------------------------------------------------------
    // Scoreboard
    //--------------------------------------------------------

    `include "apb_scoreboard.sv"

    //--------------------------------------------------------
    // Coverage
    //--------------------------------------------------------

    `include "apb_coverage.sv"

    //--------------------------------------------------------
    // Environment
    //--------------------------------------------------------

    `include "apb_env.sv"

    //--------------------------------------------------------
    // Sequences
    //--------------------------------------------------------

    `include "apb_base_sequence.sv"
    `include "apb_write_sequence.sv"
    `include "apb_read_sequence.sv"
    `include "apb_random_sequence.sv"
    `include "apb_sequential_sequence.sv"
	`include "apb_corner_sequence.sv"
	`include "apb_slave1_sequence.sv"
	`include "apb_slave2_sequence.sv"

    //--------------------------------------------------------
    // Tests
    //--------------------------------------------------------
	
    `include "apb_base_test.sv"
    `include "apb_write_test.sv"
    `include "apb_read_test.sv"
    `include "apb_random_test.sv"
	`include "apb_sequential_test.sv"
	`include "apb_corner_test.sv"
    `include "apb_slave1_test.sv"
	`include "apb_slave2_test.sv"
	`include "apb_regression_test.sv"


endpackage : apb_pkg

`endif // APB_PKG_SV