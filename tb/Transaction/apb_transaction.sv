`ifndef APB_TRANSACTION_SV
`define APB_TRANSACTION_SV

//------------------------------------------------------------
// APB Transaction
//------------------------------------------------------------

class apb_transaction extends uvm_sequence_item;

    //--------------------------------------------------------
    // Control Signals
    //--------------------------------------------------------

    rand bit transfer;
    rand bit read;
    rand bit write;

    //--------------------------------------------------------
    // Address/Data
    //--------------------------------------------------------

    rand bit [7:0] apb_write_paddr;
    rand bit [7:0] apb_read_paddr;

    rand bit [7:0] apb_write_data;

         bit [7:0] apb_read_data_out;

    //--------------------------------------------------------
    // Constructor
    //--------------------------------------------------------

    function new(string name = "apb_transaction");
        super.new(name);
    endfunction

    //--------------------------------------------------------
    // Factory Registration
    //--------------------------------------------------------

    `uvm_object_utils_begin(apb_transaction)

        `uvm_field_int(transfer,         UVM_ALL_ON)
        `uvm_field_int(read,             UVM_ALL_ON)
        `uvm_field_int(write,            UVM_ALL_ON)

        `uvm_field_int(apb_write_paddr,  UVM_ALL_ON)
        `uvm_field_int(apb_read_paddr,   UVM_ALL_ON)

        `uvm_field_int(apb_write_data,   UVM_ALL_ON)

        `uvm_field_int(apb_read_data_out,UVM_ALL_ON)

    `uvm_object_utils_end

    //--------------------------------------------------------
    // Constraints
    //--------------------------------------------------------

    // Read and write cannot occur together
    constraint rw_constraint
    {
        !(read && write);
    }

    // Transfer must be asserted for a valid transaction
    constraint transfer_constraint
    {
        transfer == 1;
    }

    //--------------------------------------------------------
    // Print
    //--------------------------------------------------------

    function void do_print(uvm_printer printer);

        super.do_print(printer);

        printer.print_field("transfer",        transfer,        1, UVM_BIN);
        printer.print_field("read",            read,            1, UVM_BIN);
        printer.print_field("write",           write,           1, UVM_BIN);

        printer.print_field("write_addr",      apb_write_paddr, 8, UVM_HEX);
        printer.print_field("read_addr",       apb_read_paddr,  8, UVM_HEX);

        printer.print_field("write_data",      apb_write_data,  8, UVM_HEX);
        printer.print_field("read_data",       apb_read_data_out,8,UVM_HEX);

    endfunction

endclass

`endif