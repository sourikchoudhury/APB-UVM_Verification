`ifndef APB_SEQUENTIAL_SEQUENCE_SV
`define APB_SEQUENTIAL_SEQUENCE_SV

//------------------------------------------------------------
// APB Sequential Write Sequence
//------------------------------------------------------------

class apb_sequential_sequence extends apb_base_sequence;

    `uvm_object_utils(apb_sequential_sequence)

    //--------------------------------------------------------
    // Constructor
    //--------------------------------------------------------

    function new(string name = "apb_sequential_sequence");
        super.new(name);
    endfunction

    //--------------------------------------------------------
    // Body
    //--------------------------------------------------------

    virtual task body();

        apb_transaction tr;

        `uvm_info(get_type_name(),
                  "Starting APB Sequential Write Sequence",
                  UVM_LOW)

        // Write to every address from 0x00 to 0x7F
        for (int addr = 0; addr < 128; addr++)
        begin

            tr = apb_transaction::type_id::create($sformatf("tr_%0d", addr));

            start_item(tr);

            tr.transfer        = 1'b1;
            tr.write           = 1'b1;
            tr.read            = 1'b0;

            tr.apb_write_paddr = addr[7:0];
            tr.apb_write_data  = addr[7:0];

            finish_item(tr);

            `uvm_info(get_type_name(),
                      $sformatf("WRITE Addr = 0x%02h Data = 0x%02h",
                                tr.apb_write_paddr,
                                tr.apb_write_data),
                      UVM_MEDIUM)

        end

    endtask

endclass

`endif