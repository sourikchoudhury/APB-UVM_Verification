`ifndef APB_ASSERTIONS_SV
`define APB_ASSERTIONS_SV

//------------------------------------------------------------
// APB Protocol Assertions
//------------------------------------------------------------

module apb_assertions(apb_if vif);

    //--------------------------------------------------------
    // 1. Reset clears all control signals
    //--------------------------------------------------------
    property p_reset_clear_controls;
        @(posedge vif.pclk)
        !vif.presetn |-> (!vif.transfer && !vif.read && !vif.write);
    endproperty

    assert property(p_reset_clear_controls)
    else
        $error("[ASSERTION FAILED] Control signals are not cleared during reset.");

    //--------------------------------------------------------
    // 2. No transaction during reset
    //--------------------------------------------------------
    property p_no_transaction_during_reset;
        @(posedge vif.pclk)
        !vif.presetn |-> !(vif.transfer || vif.read || vif.write);
    endproperty

    assert property(p_no_transaction_during_reset)
    else
        $error("[ASSERTION FAILED] Transaction detected while reset is active.");

    //--------------------------------------------------------
    // 3. Read and Write must never be asserted together
    //--------------------------------------------------------
    property p_read_write_mutex;
        @(posedge vif.pclk)
        disable iff(!vif.presetn)
        !(vif.read && vif.write);
    endproperty

    assert property(p_read_write_mutex)
    else
        $error("[ASSERTION FAILED] READ and WRITE asserted simultaneously.");

    //--------------------------------------------------------
    // 4. Read or Write requires Transfer
    //--------------------------------------------------------
    property p_command_requires_transfer;
        @(posedge vif.pclk)
        disable iff(!vif.presetn)
        (vif.read || vif.write) |-> vif.transfer;
    endproperty

    assert property(p_command_requires_transfer)
    else
        $error("[ASSERTION FAILED] READ/WRITE without TRANSFER.");

    //--------------------------------------------------------
    // 5. Transfer requires exactly one command
    //--------------------------------------------------------
    property p_transfer_has_valid_command;
        @(posedge vif.pclk)
        disable iff(!vif.presetn)
        vif.transfer |-> (vif.read ^ vif.write);
    endproperty

    assert property(p_transfer_has_valid_command)
    else
        $error("[ASSERTION FAILED] TRANSFER does not contain exactly one command.");

    //--------------------------------------------------------
    // 6. Write address remains stable
    //--------------------------------------------------------
    property p_write_addr_stable;
        @(posedge vif.pclk)
        disable iff(!vif.presetn)
        (vif.transfer && vif.write)
        |=> $stable(vif.apb_write_paddr);
    endproperty

    assert property(p_write_addr_stable)
    else
        $error("[ASSERTION FAILED] Write address changed during write transfer.");

    //--------------------------------------------------------
    // 7. Read address remains stable
    //--------------------------------------------------------
    property p_read_addr_stable;
        @(posedge vif.pclk)
        disable iff(!vif.presetn)
        (vif.transfer && vif.read)
        |=> $stable(vif.apb_read_paddr);
    endproperty

    assert property(p_read_addr_stable)
    else
        $error("[ASSERTION FAILED] Read address changed during read transfer.");

    //--------------------------------------------------------
    // 8. Write data remains stable
    //--------------------------------------------------------
    property p_write_data_stable;
        @(posedge vif.pclk)
        disable iff(!vif.presetn)
        (vif.transfer && vif.write)
        |=> $stable(vif.apb_write_data);
    endproperty

    assert property(p_write_data_stable)
    else
        $error("[ASSERTION FAILED] Write data changed during write transfer.");

    //--------------------------------------------------------
    // 9. Valid write address range
    //--------------------------------------------------------
    property p_write_addr_range;
        @(posedge vif.pclk)
        disable iff(!vif.presetn)
        (vif.transfer && vif.write)
        |-> (vif.apb_write_paddr inside {[8'd0:8'd127]});
    endproperty

    assert property(p_write_addr_range)
    else
        $error("[ASSERTION FAILED] Invalid write address.");

    //--------------------------------------------------------
    // 10. Valid read address range
    //--------------------------------------------------------
    property p_read_addr_range;
        @(posedge vif.pclk)
        disable iff(!vif.presetn)
        (vif.transfer && vif.read)
        |-> (vif.apb_read_paddr inside {[8'd0:8'd127]});
    endproperty

    assert property(p_read_addr_range)
    else
        $error("[ASSERTION FAILED] Invalid read address.");

    //--------------------------------------------------------
    // 11. Control signals must never be X during transfer
    //--------------------------------------------------------
    property p_control_not_unknown;
        @(posedge vif.pclk)
        disable iff(!vif.presetn)
        vif.transfer |-> (!$isunknown(vif.transfer) &&
                          !$isunknown(vif.read) &&
                          !$isunknown(vif.write));
    endproperty

    assert property(p_control_not_unknown)
    else
        $error("[ASSERTION FAILED] Unknown value detected on control signals.");

    //--------------------------------------------------------
    // 12. Read data must not be X during read transfer
    //--------------------------------------------------------
    property p_read_data_valid;
        @(posedge vif.pclk)
        disable iff(!vif.presetn)
        (vif.transfer && vif.read)
        |=> (!$isunknown(vif.apb_read_data_out));
    endproperty

    assert property(p_read_data_valid)
    else
        $error("[ASSERTION FAILED] Read data contains unknown value.");

endmodule

`endif