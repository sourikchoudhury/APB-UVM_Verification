`ifndef APB_RANDOM_SEQUENCE_SV
`define APB_RANDOM_SEQUENCE_SV

//------------------------------------------------------------
// APB Random Read/Write Sequence
//------------------------------------------------------------

class apb_random_sequence extends apb_base_sequence;

    `uvm_object_utils(apb_random_sequence)

    //--------------------------------------------------------
    // Constructor
    //--------------------------------------------------------

    function new(string name = "apb_random_sequence");
        super.new(name);
    endfunction

    //--------------------------------------------------------
    // Body
    //--------------------------------------------------------

    virtual task body();

        apb_transaction tr;

        `uvm_info(get_type_name(),
                  "Starting APB Random Sequence",
                  UVM_LOW)

        repeat (100)
        begin

            tr = apb_transaction::type_id::create("tr");

            start_item(tr);

            assert(tr.randomize() with
            {
                transfer == 1;

                // Exactly one operation
                read != write;

                if (write)
                    apb_write_paddr inside {[8'h00:8'h7F]};

                if (read)
                    apb_read_paddr inside {[8'h00:8'h7F]};
            })
            else
            begin
                `uvm_error(get_type_name(),
                           "Randomization failed in APB Random Sequence")
            end

            finish_item(tr);

            if (tr.write)
            begin
                `uvm_info(get_type_name(),
                          $sformatf("WRITE Addr = 0x%0h Data = 0x%0h",
                                    tr.apb_write_paddr,
                                    tr.apb_write_data),
                          UVM_MEDIUM)
            end
            else
            begin
                `uvm_info(get_type_name(),
                          $sformatf("READ Addr = 0x%0h Data = 0x%0h",
                                    tr.apb_read_paddr,
                                    tr.apb_read_data_out),
                          UVM_MEDIUM)
            end

        end

    endtask

endclass

`endif