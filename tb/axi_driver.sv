class axi_driver extends uvm_driver #(axi_transaction);

    `uvm_component_utils(axi_driver)

    virtual axi_if vif;


    function new(
        string name = "axi_driver",
        uvm_component parent = null
    );

        super.new(name, parent);

    endfunction


    // -----------------------------------------------------
    // BUILD PHASE
    // -----------------------------------------------------

    function void build_phase(uvm_phase phase);

        super.build_phase(phase);

        if (!uvm_config_db#(virtual axi_if)::get(
                this,
                "",
                "vif",
                vif
            )) begin

            `uvm_fatal(
                "DRIVER",
                "Virtual AXI interface was not found"
            )

        end

    endfunction


    // -----------------------------------------------------
    // RUN PHASE
    // -----------------------------------------------------

    task run_phase(uvm_phase phase);

        axi_transaction tr;

        initialize_signals();

        // Wait until reset is released
        wait(vif.aresetn == 1'b1);

        forever begin

            seq_item_port.get_next_item(tr);

            if (tr.write)
                drive_write(tr);
            else
                drive_read(tr);

            seq_item_port.item_done();

        end

    endtask


    // -----------------------------------------------------
    // INITIALIZE INTERFACE SIGNALS
    // -----------------------------------------------------

    task initialize_signals();

        vif.awaddr  <= '0;
        vif.awvalid <= 1'b0;

        vif.wdata   <= '0;
        vif.wvalid  <= 1'b0;

        vif.bready  <= 1'b0;

        vif.araddr  <= '0;
        vif.arvalid <= 1'b0;

        vif.rready  <= 1'b0;

    endtask


    // -----------------------------------------------------
    // AXI WRITE TRANSACTION
    // -----------------------------------------------------

    task drive_write(axi_transaction tr);

        @(posedge vif.aclk);

        vif.awaddr  <= tr.addr;
        vif.awvalid <= 1'b1;

        vif.wdata   <= tr.data;
        vif.wvalid  <= 1'b1;


        // Wait until both address and data are accepted
        do begin
            @(posedge vif.aclk);
        end
        while (!(vif.awready && vif.wready));


        vif.awvalid <= 1'b0;
        vif.wvalid  <= 1'b0;


        // Ready to accept write response
        vif.bready <= 1'b1;


        do begin
            @(posedge vif.aclk);
        end
        while (!vif.bvalid);


        `uvm_info(
            "AXI_DRIVER",
            $sformatf(
                "WRITE: addr=0x%02h data=0x%08h response=%0b",
                tr.addr,
                tr.data,
                vif.bresp
            ),
            UVM_MEDIUM
        )


        @(posedge vif.aclk);

        vif.bready <= 1'b0;

    endtask


    // -----------------------------------------------------
    // AXI READ TRANSACTION
    // -----------------------------------------------------

    task drive_read(axi_transaction tr);

        @(posedge vif.aclk);

        vif.araddr  <= tr.addr;
        vif.arvalid <= 1'b1;


        // Wait for read address handshake
        do begin
            @(posedge vif.aclk);
        end
        while (!vif.arready);


        vif.arvalid <= 1'b0;

        vif.rready <= 1'b1;


        // Wait until DUT returns data
        do begin
            @(posedge vif.aclk);
        end
        while (!vif.rvalid);


        `uvm_info(
            "AXI_DRIVER",
            $sformatf(
                "READ: addr=0x%02h data=0x%08h response=%0b",
                tr.addr,
                vif.rdata,
                vif.rresp
            ),
            UVM_MEDIUM
        )


        @(posedge vif.aclk);

        vif.rready <= 1'b0;

    endtask

endclass