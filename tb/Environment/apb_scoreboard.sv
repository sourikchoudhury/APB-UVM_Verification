`ifndef APB_SCOREBOARD_SV
`define APB_SCOREBOARD_SV

//------------------------------------------------------------
// APB Scoreboard
//------------------------------------------------------------

class apb_scoreboard extends uvm_scoreboard;

    //--------------------------------------------------------
    // Factory Registration
    //--------------------------------------------------------

    `uvm_component_utils(apb_scoreboard)

    //--------------------------------------------------------
    // Analysis Port
    //--------------------------------------------------------

    uvm_analysis_imp #(apb_transaction, apb_scoreboard) analysis_export;

    //--------------------------------------------------------
    // Reference Memory Model
    //--------------------------------------------------------

    bit [7:0] slave1_mem [0:63];
    bit [7:0] slave2_mem [0:63];

    //--------------------------------------------------------
    // Constructor
    //--------------------------------------------------------

    function new(string name = "apb_scoreboard",
                 uvm_component parent = null);

        super.new(name, parent);

    endfunction

    //--------------------------------------------------------
    // Build Phase
    //--------------------------------------------------------

    function void build_phase(uvm_phase phase);

        super.build_phase(phase);

        analysis_export = new("analysis_export", this);

        foreach(slave1_mem[i])
            slave1_mem[i] = '0;

        foreach(slave2_mem[i])
            slave2_mem[i] = '0;

    endfunction

    //--------------------------------------------------------
    // Analysis Write Function
    //--------------------------------------------------------

    function void write(apb_transaction tr);

        bit [7:0] expected_data;

        //----------------------------------------------------
        // WRITE Transaction
        //----------------------------------------------------

        if(tr.transfer && tr.write)
        begin

            if(tr.apb_write_paddr < 64)
            begin
                slave1_mem[tr.apb_write_paddr] =
                    tr.apb_write_data;
            end
            else if(tr.apb_write_paddr < 128)
            begin
                slave2_mem[tr.apb_write_paddr - 64] =
                    tr.apb_write_data;
            end

            `uvm_info(get_type_name(),
                      $sformatf(
                      "WRITE : ADDR=0x%0h DATA=0x%0h",
                      tr.apb_write_paddr,
                      tr.apb_write_data),
                      UVM_MEDIUM)

        end

        //----------------------------------------------------
        // READ Transaction
        //----------------------------------------------------

        if(tr.transfer && tr.read)
        begin

            if(tr.apb_read_paddr < 64)
                expected_data =
                    slave1_mem[tr.apb_read_paddr];

            else if(tr.apb_read_paddr < 128)
                expected_data =
                    slave2_mem[tr.apb_read_paddr - 64];

            else
                expected_data = 8'h00;

            //------------------------------------------------
            // Compare
            //------------------------------------------------

            if(expected_data == tr.apb_read_data_out)
            begin

                `uvm_info(get_type_name(),
                          $sformatf(
                          "READ PASS : ADDR=0x%0h EXPECTED=0x%0h RECEIVED=0x%0h",
                          tr.apb_read_paddr,
                          expected_data,
                          tr.apb_read_data_out),
                          UVM_LOW)

            end
            else
            begin

                `uvm_error(get_type_name(),
                           $sformatf(
                           "READ FAIL : ADDR=0x%0h EXPECTED=0x%0h RECEIVED=0x%0h",
                           tr.apb_read_paddr,
                           expected_data,
                           tr.apb_read_data_out))

            end

        end

    endfunction

endclass

`endif