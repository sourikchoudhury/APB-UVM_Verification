`ifndef APB_WRITE_SEQUENCE_SV
`define APB_WRITE_SEQUENCE_SV

//------------------------------------------------------------
// APB Write Sequence
//------------------------------------------------------------

class apb_write_sequence extends apb_base_sequence;

    `uvm_object_utils(apb_write_sequence)

    //--------------------------------------------------------
    // Constructor
    //--------------------------------------------------------

    function new(string name = "apb_write_sequence");
        super.new(name);
    endfunction

    //--------------------------------------------------------
    // Body
    //--------------------------------------------------------

    virtual task body();

        apb_transaction tr;

        `uvm_info(get_type_name(),
                  "Starting APB Write Sequence",
                  UVM_LOW)

        repeat (20)
        begin

            tr = apb_transaction::type_id::create("tr");

            start_item(tr);

            assert(tr.randomize() with
            {
                transfer == 1;
                write    == 1;
                read     == 0;

                apb_write_paddr inside {[8'h00:8'h7F]};
            })
            else
            begin
                `uvm_error(get_type_name(),
                           "Randomization failed in APB Write Sequence")
            end

            finish_item(tr);

            `uvm_info(get_type_name(),
                      $sformatf("WRITE Addr = 0x%0h Data = 0x%0h",
                                tr.apb_write_paddr,
                                tr.apb_write_data),
                      UVM_MEDIUM)

        end

    endtask

endclass

`endif