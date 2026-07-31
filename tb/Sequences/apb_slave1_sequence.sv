`ifndef APB_SLAVE1_SEQUENCE_SV
`define APB_SLAVE1_SEQUENCE_SV

class apb_slave1_sequence extends apb_base_sequence;

  `uvm_object_utils(apb_slave1_sequence)

  apb_transaction tr;

  function new(string name = "apb_slave1_sequence");
    super.new(name);
  endfunction

  virtual task body();

    repeat (20) begin

      tr = apb_transaction::type_id::create("tr");

      start_item(tr);

      assert(tr.randomize() with {
        transfer        == 1;
        read != write;

        if (write)
          apb_write_paddr inside {[0:63]};

        if (read)
          apb_read_paddr inside {[0:63]};
      });

      finish_item(tr);

    end

  endtask

endclass

`endif