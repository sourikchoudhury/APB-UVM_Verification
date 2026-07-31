module apb_master(

    input              pclk,
    input              presetn,

    // User Interface
    input              transfer,
    input              read,
    input              write,

    input      [7:0]   apb_write_paddr,
    input      [7:0]   apb_read_paddr,
    input      [7:0]   apb_write_data,

    // APB Slave Response
    input      [7:0]   prdata,
    input              pready,

    // APB Bus
    output             psel1,
    output             psel2,
    output reg         penable,
    output reg         pwrite,
    output reg [7:0]   paddr,
    output reg [7:0]   pwdata,

    // User Output
    output reg [7:0]   apb_read_data_out,

    output             pslverr
);

//////////////////////////////////////////////////////////////
// State Declaration
//////////////////////////////////////////////////////////////

localparam IDLE   = 2'b00;
localparam SETUP  = 2'b01;
localparam ENABLE = 2'b10;

reg [1:0] present_state;
reg [1:0] next_state;

//////////////////////////////////////////////////////////////
// Slave Select
//////////////////////////////////////////////////////////////

assign psel1 = ((present_state == SETUP) || (present_state == ENABLE))
               && (paddr < 8'd64);

assign psel2 = ((present_state == SETUP) || (present_state == ENABLE))
               && (paddr >= 8'd64) && (paddr < 8'd128);

//////////////////////////////////////////////////////////////
// Master does not generate PSLVERR
//////////////////////////////////////////////////////////////

assign pslverr = 1'b0;

//////////////////////////////////////////////////////////////
// State Register
//////////////////////////////////////////////////////////////

always @(posedge pclk or negedge presetn)
begin
    if(!presetn)
        present_state <= IDLE;
    else
        present_state <= next_state;
end

//////////////////////////////////////////////////////////////
// Next-State Logic
//////////////////////////////////////////////////////////////

always @(*)
begin

    next_state = present_state;

    case(present_state)

        IDLE :
        begin
            if(transfer)
                next_state = SETUP;
        end

        SETUP :
        begin
            next_state = ENABLE;
        end

        ENABLE :
        begin

            if(!pready)
                next_state = ENABLE;

            else if(transfer)
                next_state = SETUP;

            else
                next_state = IDLE;

        end

        default :
            next_state = IDLE;

    endcase

end

//////////////////////////////////////////////////////////////
// Output Register Logic
//////////////////////////////////////////////////////////////

always @(posedge pclk or negedge presetn)
begin

    if(!presetn)
    begin
        penable           <= 1'b0;
        pwrite            <= 1'b0;
        paddr             <= 8'd0;
        pwdata            <= 8'd0;
        apb_read_data_out <= 8'd0;
    end

    else
    begin

        case(present_state)

        //////////////////////////////////////////////////////
        // IDLE
        //////////////////////////////////////////////////////

        IDLE :
        begin
            penable <= 1'b0;
            pwrite  <= 1'b0;
        end

        //////////////////////////////////////////////////////
        // SETUP
        //////////////////////////////////////////////////////

        SETUP :
        begin

            penable <= 1'b0;

            if(write && !read)
            begin
                pwrite <= 1'b1;
                paddr  <= apb_write_paddr;
                pwdata <= apb_write_data;
            end

            else if(read && !write)
            begin
                pwrite <= 1'b0;
                paddr  <= apb_read_paddr;
            end

        end

        //////////////////////////////////////////////////////
        // ENABLE
        //////////////////////////////////////////////////////

        ENABLE :
        begin

            penable <= 1'b1;

            if(write && !read)
            begin
                pwrite <= 1'b1;
            end

            else if(read && !write)
            begin
                pwrite <= 1'b0;

                if(pready)
                    apb_read_data_out <= prdata;
            end

        end

        default :
        begin
            penable <= 1'b0;
        end

        endcase

    end

end

endmodule