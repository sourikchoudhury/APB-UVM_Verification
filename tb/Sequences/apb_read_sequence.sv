`ifndef APB_READ_SEQUENCE_SV
`define APB_READ_SEQUENCE_SV

//------------------------------------------------------------
// APB Read Sequence
//------------------------------------------------------------

class apb_read_sequence extends apb_base_sequence;

    `uvm_object_utils(apb_read_sequence)

    //--------------------------------------------------------
    // Constructor
    //--------------------------------------------------------

    function new(string name = "apb_read_sequence");
        super.new(name);
    endfunction

    //--------------------------------------------------------
    // Body
    //--------------------------------------------------------

    virtual task body();

        apb_transaction tr;

        `uvm_info(get_type_name(),
                  "Starting APB Read Sequence",
                  UVM_LOW)

        repeat (20)
        begin

            tr = apb_transaction::type_id::create("tr");

            start_item(tr);

            assert(tr.randomize() with
            {
                transfer == 1;
                read      == 1;
                write     == 0;

                apb_read_paddr inside {[8'h00:8'h7F]};
            })
            else
            begin
                `uvm_error(get_type_name(),
                           "Randomization failed in APB Read Sequence")
            end

            finish_item(tr);

            `uvm_info(get_type_name(),
                      $sformatf("READ Addr = 0x%0h Data = 0x%0h",
                                tr.apb_read_paddr,
                                tr.apb_read_data_out),
                      UVM_MEDIUM)

        end

    endtask

endclass

`endif