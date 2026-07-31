`ifndef APB_DRIVER_SV
`define APB_DRIVER_SV

//------------------------------------------------------------
// APB Driver
//------------------------------------------------------------

class apb_driver extends uvm_driver #(apb_transaction);

    //--------------------------------------------------------
    // Factory Registration
    //--------------------------------------------------------

    `uvm_component_utils(apb_driver)

    //--------------------------------------------------------
    // Virtual Interface
    //--------------------------------------------------------

    virtual apb_if.DRIVER vif;

    //--------------------------------------------------------
    // Constructor
    //--------------------------------------------------------

    function new(string name = "apb_driver",
                 uvm_component parent = null);
        super.new(name, parent);
    endfunction

    //--------------------------------------------------------
    // Build Phase
    //--------------------------------------------------------

    function void build_phase(uvm_phase phase);

        super.build_phase(phase);

        if(!uvm_config_db #(virtual apb_if.DRIVER)::get(
                this,
                "",
                "vif",
                vif))
        begin
            `uvm_fatal(get_type_name(),
                       "Failed to get virtual interface")
        end

    endfunction

    //--------------------------------------------------------
    // Run Phase
    //--------------------------------------------------------

    task run_phase(uvm_phase phase);

        apb_transaction tr;

        initialize_bus();

        forever
        begin

            seq_item_port.get_next_item(tr);

            drive_transaction(tr);

            seq_item_port.item_done();

        end

    endtask

    //--------------------------------------------------------
    // Initialize Interface
    //--------------------------------------------------------

    task initialize_bus();

        vif.presetn         <= 0;

        vif.transfer        <= 0;
        vif.read            <= 0;
        vif.write           <= 0;

        vif.apb_write_paddr <= 0;
        vif.apb_read_paddr  <= 0;
        vif.apb_write_data  <= 0;

        repeat(5) @(posedge vif.pclk);

        vif.presetn <= 1;

        @(posedge vif.pclk);

    endtask

    //--------------------------------------------------------
    // Drive Transaction
    //--------------------------------------------------------

    task drive_transaction(apb_transaction tr);

        @(posedge vif.pclk);

        //--------------------------------------------
        // Drive Control
        //--------------------------------------------

        vif.transfer <= tr.transfer;
        vif.read     <= tr.read;
        vif.write    <= tr.write;

        //--------------------------------------------
        // Drive Address/Data
        //--------------------------------------------

        vif.apb_write_paddr <= tr.apb_write_paddr;
        vif.apb_read_paddr  <= tr.apb_read_paddr;

        vif.apb_write_data  <= tr.apb_write_data;

        //--------------------------------------------
        // Wait One Clock
        //--------------------------------------------

        @(posedge vif.pclk);

        //--------------------------------------------
        // Capture Read Data
        //--------------------------------------------

        if(tr.read)
            tr.apb_read_data_out = vif.apb_read_data_out;

        //--------------------------------------------
        // Deassert Bus
        //--------------------------------------------

        vif.transfer <= 0;
        vif.read     <= 0;
        vif.write    <= 0;

        @(posedge vif.pclk);

        //--------------------------------------------
        // Transaction Print
        //--------------------------------------------

        `uvm_info(get_type_name(),
                  $sformatf(
                  "TRANSFER=%0d READ=%0d WRITE=%0d WADDR=0x%0h RADDR=0x%0h WDATA=0x%0h RDATA=0x%0h",
                  tr.transfer,
                  tr.read,
                  tr.write,
                  tr.apb_write_paddr,
                  tr.apb_read_paddr,
                  tr.apb_write_data,
                  tr.apb_read_data_out),
                  UVM_MEDIUM)

    endtask

endclass

`endif