`ifndef APB_IF_SV
`define APB_IF_SV

//------------------------------------------------------------
// APB Interface
//------------------------------------------------------------

interface apb_if(input logic pclk);

    //--------------------------------------------------------
    // Reset
    //--------------------------------------------------------

    logic presetn;

    //--------------------------------------------------------
    // Control Signals
    //--------------------------------------------------------

    logic transfer;
    logic read;
    logic write;

    //--------------------------------------------------------
    // Address/Data Signals
    //--------------------------------------------------------

    logic [7:0] apb_write_paddr;
    logic [7:0] apb_read_paddr;

    logic [7:0] apb_write_data;
    logic [7:0] apb_read_data_out;

    //--------------------------------------------------------
    // Driver Modport
    //--------------------------------------------------------

    modport DRIVER
    (
        input  pclk,

        output presetn,

        output transfer,
        output read,
        output write,

        output apb_write_paddr,
        output apb_read_paddr,
        output apb_write_data,

        input  apb_read_data_out
    );

    //--------------------------------------------------------
    // Monitor Modport
    //--------------------------------------------------------

    modport MONITOR
    (
        input pclk,

        input presetn,

        input transfer,
        input read,
        input write,

        input apb_write_paddr,
        input apb_read_paddr,
        input apb_write_data,

        input apb_read_data_out
    );

endinterface

`endif