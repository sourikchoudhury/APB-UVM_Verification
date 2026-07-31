`ifndef APB_MONITOR_SV
`define APB_MONITOR_SV

//------------------------------------------------------------
// APB Monitor
//------------------------------------------------------------

class apb_monitor extends uvm_monitor;

    //--------------------------------------------------------
    // Factory Registration
    //--------------------------------------------------------

    `uvm_component_utils(apb_monitor)

    //--------------------------------------------------------
    // Virtual Interface
    //--------------------------------------------------------

    virtual apb_if.MONITOR vif;

    //--------------------------------------------------------
    // Analysis Port
    //--------------------------------------------------------

    uvm_analysis_port #(apb_transaction) ap;

    //--------------------------------------------------------
    // Constructor
    //--------------------------------------------------------

    function new(string name = "apb_monitor",
                 uvm_component parent = null);

        super.new(name, parent);

    endfunction

    //--------------------------------------------------------
    // Build Phase
    //--------------------------------------------------------

    function void build_phase(uvm_phase phase);

        super.build_phase(phase);

        ap = new("ap", this);

        if(!uvm_config_db #(virtual apb_if.MONITOR)::get(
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

        forever
        begin

            @(posedge vif.pclk);

            if(vif.transfer)
            begin

                tr = apb_transaction::type_id::create("tr", this);

                //----------------------------------------
                // Sample Control Signals
                //----------------------------------------

                tr.transfer = vif.transfer;
                tr.read     = vif.read;
                tr.write    = vif.write;

                //----------------------------------------
                // Sample Address/Data
                //----------------------------------------

                tr.apb_write_paddr = vif.apb_write_paddr;
                tr.apb_read_paddr  = vif.apb_read_paddr;
                tr.apb_write_data  = vif.apb_write_data;

                //----------------------------------------
                // Read Data
                //----------------------------------------

                @(posedge vif.pclk);

                if(vif.read)
                    tr.apb_read_data_out = vif.apb_read_data_out;

                //----------------------------------------
                // Send Transaction
                //----------------------------------------

                ap.write(tr);

                //----------------------------------------
                // Print Transaction
                //----------------------------------------

                `uvm_info(get_type_name(),
                    $sformatf(
                    "MONITOR: TRANSFER=%0d READ=%0d WRITE=%0d WADDR=0x%0h RADDR=0x%0h WDATA=0x%0h RDATA=0x%0h",
                    tr.transfer,
                    tr.read,
                    tr.write,
                    tr.apb_write_paddr,
                    tr.apb_read_paddr,
                    tr.apb_write_data,
                    tr.apb_read_data_out),
                    UVM_MEDIUM)

            end

        end

    endtask

endclass

`endif