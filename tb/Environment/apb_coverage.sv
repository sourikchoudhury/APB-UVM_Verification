`ifndef APB_COVERAGE_SV
`define APB_COVERAGE_SV

//------------------------------------------------------------
// APB Functional Coverage
//------------------------------------------------------------

class apb_coverage extends uvm_subscriber #(apb_transaction);

    //--------------------------------------------------------
    // Factory Registration
    //--------------------------------------------------------

    `uvm_component_utils(apb_coverage)

    //--------------------------------------------------------
    // Transaction Handle
    //--------------------------------------------------------

    apb_transaction tr;

    //--------------------------------------------------------
    // Covergroup
    //--------------------------------------------------------

    covergroup apb_cg;

        //----------------------------------------------------
        // Transfer
        //----------------------------------------------------

        cp_transfer : coverpoint tr.transfer
        {
            bins transfer = {1};
        }

        //----------------------------------------------------
        // Read
        //----------------------------------------------------

        cp_read : coverpoint tr.read
        {
            bins read = {1};
        }

        //----------------------------------------------------
        // Write
        //----------------------------------------------------

        cp_write : coverpoint tr.write
        {
            bins write = {1};
        }

        //----------------------------------------------------
        // Write Address
        //----------------------------------------------------

        cp_write_addr : coverpoint tr.apb_write_paddr
        {
            bins slave1 = {[0:63]};
            bins slave2 = {[64:127]};
        }

        //----------------------------------------------------
        // Read Address
        //----------------------------------------------------

        cp_read_addr : coverpoint tr.apb_read_paddr
        {
            bins slave1 = {[0:63]};
            bins slave2 = {[64:127]};
        }

        //----------------------------------------------------
        // Write Data
        //----------------------------------------------------

        cp_write_data : coverpoint tr.apb_write_data
        {
            bins zero = {8'h00};
            bins max  = {8'hFF};
            bins mid[] = {[1:254]};
        }

        //----------------------------------------------------
        // Read Data
        //----------------------------------------------------

        cp_read_data : coverpoint tr.apb_read_data_out
        {
            bins zero = {8'h00};
            bins max  = {8'hFF};
            bins mid[] = {[1:254]};
        }

        //----------------------------------------------------
        // Read/Write Cross Coverage
        //----------------------------------------------------

        cross_rw : cross cp_read, cp_write;

        //----------------------------------------------------
        // Address Cross Coverage
        //----------------------------------------------------

        cross_write : cross cp_write, cp_write_addr;

        cross_read : cross cp_read, cp_read_addr;

    endgroup

    //--------------------------------------------------------
    // Constructor
    //--------------------------------------------------------

    function new(string name = "apb_coverage",
                 uvm_component parent = null);

        super.new(name, parent);

        apb_cg = new();

    endfunction

    //--------------------------------------------------------
    // Subscriber Write Function
    //--------------------------------------------------------

    function void write(apb_transaction t);

        tr = t;

        apb_cg.sample();

    endfunction

endclass

`endif