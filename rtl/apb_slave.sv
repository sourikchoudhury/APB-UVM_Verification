module apb_slave #(

    parameter BASE_ADDR = 8'd0

)(

    input              pclk,
    input              presetn,

    input              psel,
    input              penable,
    input              pwrite,

    input      [7:0]   paddr,
    input      [7:0]   pwdata,

    output reg [7:0]   prdata,
    output reg         pready,
    output reg         pslverr

);

//////////////////////////////////////////////////////////////
// Local Memory
//////////////////////////////////////////////////////////////

reg [7:0] mem [0:63];

reg [5:0] local_addr;

integer i;

//////////////////////////////////////////////////////////////
// Address Translation
//////////////////////////////////////////////////////////////

always @(*)
begin
    local_addr = paddr - BASE_ADDR;
end

//////////////////////////////////////////////////////////////
// APB Slave
//////////////////////////////////////////////////////////////

always @(posedge pclk or negedge presetn)
begin

    if(!presetn)
    begin

        pready  <= 1'b0;
        pslverr <= 1'b0;
        prdata  <= 8'd0;

        for(i=0;i<64;i=i+1)
            mem[i] <= 8'd0;

    end

    else
    begin

        //////////////////////////////////////////////////////
        // Default Outputs
        //////////////////////////////////////////////////////

        pready  <= 1'b0;
        pslverr <= 1'b0;

        //////////////////////////////////////////////////////
        // ACCESS Phase
        //////////////////////////////////////////////////////

        if(psel && penable)
        begin

            ////////////////////////////////////////////////
            // Address Range Check
            ////////////////////////////////////////////////

            if((paddr < BASE_ADDR) || (paddr >= BASE_ADDR + 8'd64))
            begin

                pready  <= 1'b1;
                pslverr <= 1'b1;

            end

            ////////////////////////////////////////////////
            // WRITE
            ////////////////////////////////////////////////

            else if(pwrite)
            begin

                mem[local_addr] <= pwdata;
                pready <= 1'b1;

            end

            ////////////////////////////////////////////////
            // READ
            ////////////////////////////////////////////////

            else
            begin

                prdata <= mem[local_addr];
                pready <= 1'b1;

            end

        end

    end

end

endmodule