`ifndef APB_CORNER_SEQUENCE_SV
`define APB_CORNER_SEQUENCE_SV

//------------------------------------------------------------
// APB Corner Case Sequence
//------------------------------------------------------------

class apb_corner_sequence extends apb_base_sequence;

    `uvm_object_utils(apb_corner_sequence)

    //--------------------------------------------------------
    // Constructor
    //--------------------------------------------------------

    function new(string name = "apb_corner_sequence");
        super.new(name);
    endfunction

    //--------------------------------------------------------
    // Body
    //--------------------------------------------------------

    virtual task body();

        apb_transaction tr;

        `uvm_info(get_type_name(),
                  "Starting APB Corner Case Sequence",
                  UVM_LOW)

        //----------------------------------------------------
        // Write to Lowest Address (0x00)
        //----------------------------------------------------

        tr = apb_transaction::type_id::create("write_low");

        start_item(tr);

        tr.transfer        = 1'b1;
        tr.write           = 1'b1;
        tr.read            = 1'b0;
        tr.apb_write_paddr = 8'h00;
        tr.apb_write_data  = 8'hAA;

        finish_item(tr);

        //----------------------------------------------------
        // Read from Lowest Address (0x00)
        //----------------------------------------------------

        tr = apb_transaction::type_id::create("read_low");

        start_item(tr);

        tr.transfer       = 1'b1;
        tr.write          = 1'b0;
        tr.read           = 1'b1;
        tr.apb_read_paddr = 8'h00;

        finish_item(tr);

        //----------------------------------------------------
        // Write to Highest Address (0x7F)
        //----------------------------------------------------

        tr = apb_transaction::type_id::create("write_high");

        start_item(tr);

        tr.transfer        = 1'b1;
        tr.write           = 1'b1;
        tr.read            = 1'b0;
        tr.apb_write_paddr = 8'h7F;
        tr.apb_write_data  = 8'h55;

        finish_item(tr);

        //----------------------------------------------------
        // Read from Highest Address (0x7F)
        //----------------------------------------------------

        tr = apb_transaction::type_id::create("read_high");

        start_item(tr);

        tr.transfer       = 1'b1;
        tr.write          = 1'b0;
        tr.read           = 1'b1;
        tr.apb_read_paddr = 8'h7F;

        finish_item(tr);

        `uvm_info(get_type_name(),
                  "Completed APB Corner Case Sequence",
                  UVM_LOW)

    endtask

endclass

`endif