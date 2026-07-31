`timescale 1ns/1ps

//------------------------------------------------------------
// Include Interface and Package
//------------------------------------------------------------

`include "apb_if.sv"
`include "apb_pkg.sv"

//-------------------------------------
//Include Assertions
//------------------------------
`include "apb_assertions.sv"

//------------------------------------------------------------
// Testbench Top
//------------------------------------------------------------

module tb_top;

    //--------------------------------------------------------
    // Import Packages
    //--------------------------------------------------------

    import uvm_pkg::*;
    import apb_pkg::*;

    //--------------------------------------------------------
    // Clock Generation
    //--------------------------------------------------------

    logic pclk;

    initial
        pclk = 0;

    always #5 pclk = ~pclk;

    //--------------------------------------------------------
    // Interface
    //--------------------------------------------------------

    apb_if apb_vif(pclk);
  	apb_assertions apb_assert_inst(apb_vif);

    //--------------------------------------------------------
    // DUT
    //--------------------------------------------------------

    apb_top dut
    (
        .pclk               (pclk),
        .presetn            (apb_vif.presetn),

        .transfer           (apb_vif.transfer),
        .read               (apb_vif.read),
        .write              (apb_vif.write),

        .apb_write_paddr    (apb_vif.apb_write_paddr),
        .apb_read_paddr     (apb_vif.apb_read_paddr),

        .apb_write_data     (apb_vif.apb_write_data),

        .apb_read_data_out  (apb_vif.apb_read_data_out)
    );

    //--------------------------------------------------------
    // UVM Configuration
    //--------------------------------------------------------

    initial
    begin

        // Driver Interface

        uvm_config_db #(virtual apb_if.DRIVER)::set(
            null,
            "*",
            "vif",
            apb_vif
        );

        // Monitor Interface

        uvm_config_db #(virtual apb_if.MONITOR)::set(
            null,
            "*",
            "vif",
            apb_vif
        );

        //----------------------------------------------------
        // Start UVM Test
        //----------------------------------------------------

      run_test("apb_write_test");

    end

    //--------------------------------------------------------
    // Waveform Dump
    //--------------------------------------------------------

    initial
    begin

        $dumpfile("apb_uvm.vcd");
        $dumpvars(0, tb_top);

    end

endmodule