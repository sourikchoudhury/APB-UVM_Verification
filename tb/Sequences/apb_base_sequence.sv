`ifndef APB_BASE_SEQUENCE_SV
`define APB_BASE_SEQUENCE_SV

//------------------------------------------------------------
// APB Base Sequence
//------------------------------------------------------------

class apb_base_sequence extends uvm_sequence #(apb_transaction);

    `uvm_object_utils(apb_base_sequence)

    //--------------------------------------------------------
    // Constructor
    //--------------------------------------------------------

    function new(string name = "apb_base_sequence");
        super.new(name);
    endfunction

    //--------------------------------------------------------
    // Body
    //--------------------------------------------------------

    virtual task body();

        `uvm_info(get_type_name(),
                  "Starting APB Base Sequence",
                  UVM_LOW)

    endtask

endclass

`endif