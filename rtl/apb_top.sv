`include "apb_master.sv"
`include "apb_slave.sv"

module apb_top(

    input             pclk,
    input             presetn,

    // User Interface
    input             transfer,
    input             read,
    input             write,

    input      [7:0]  apb_write_paddr,
    input      [7:0]  apb_read_paddr,
    input      [7:0]  apb_write_data,

    output     [7:0]  apb_read_data_out

);

//////////////////////////////////////////////////////////////
// Internal Signals
//////////////////////////////////////////////////////////////

wire        psel1;
wire        psel2;

wire        penable;
wire        pwrite;

wire [7:0]  paddr;
wire [7:0]  pwdata;

wire [7:0]  prdata_slave1;
wire [7:0]  prdata_slave2;

wire        pready_slave1;
wire        pready_slave2;

wire        pslverr_slave1;
wire        pslverr_slave2;

wire [7:0]  prdata;
wire        pready;
wire        pslverr;

//////////////////////////////////////////////////////////////
// APB Master
//////////////////////////////////////////////////////////////

apb_master master(

    .pclk(pclk),
    .presetn(presetn),

    .transfer(transfer),
    .read(read),
    .write(write),

    .apb_write_paddr(apb_write_paddr),
    .apb_read_paddr(apb_read_paddr),
    .apb_write_data(apb_write_data),

    .prdata(prdata),
    .pready(pready),

    .psel1(psel1),
    .psel2(psel2),

    .penable(penable),
    .pwrite(pwrite),
    .paddr(paddr),
    .pwdata(pwdata),

    .apb_read_data_out(apb_read_data_out),

    .pslverr(pslverr)

);

//////////////////////////////////////////////////////////////
// APB Slave 1
// Address Range : 0x00 - 0x3F
//////////////////////////////////////////////////////////////

apb_slave #(

    .BASE_ADDR(8'd0)

) slave1(

    .pclk(pclk),
    .presetn(presetn),

    .psel(psel1),
    .penable(penable),
    .pwrite(pwrite),

    .paddr(paddr),
    .pwdata(pwdata),

    .prdata(prdata_slave1),
    .pready(pready_slave1),
    .pslverr(pslverr_slave1)

);

//////////////////////////////////////////////////////////////
// APB Slave 2
// Address Range : 0x40 - 0x7F
//////////////////////////////////////////////////////////////

apb_slave #(

    .BASE_ADDR(8'd64)

) slave2(

    .pclk(pclk),
    .presetn(presetn),

    .psel(psel2),
    .penable(penable),
    .pwrite(pwrite),

    .paddr(paddr),
    .pwdata(pwdata),

    .prdata(prdata_slave2),
    .pready(pready_slave2),
    .pslverr(pslverr_slave2)

);

//////////////////////////////////////////////////////////////
// Read Data Multiplexer
//////////////////////////////////////////////////////////////

assign prdata = (psel1) ? prdata_slave1 :
                (psel2) ? prdata_slave2 :
                8'd0;

//////////////////////////////////////////////////////////////
// Ready Multiplexer
//////////////////////////////////////////////////////////////

assign pready = (psel1) ? pready_slave1 :
                (psel2) ? pready_slave2 :
                1'b0;

//////////////////////////////////////////////////////////////
// Error Multiplexer
//////////////////////////////////////////////////////////////

assign pslverr = (psel1) ? pslverr_slave1 :
                 (psel2) ? pslverr_slave2 :
                 1'b0;

endmodule