class axi_monitor extends uvm_monitor;

    `uvm_component_utils(axi_monitor)

    virtual axi_if vif;

    uvm_analysis_port #(axi_transaction) analysis_port;

    bit [7:0] pending_read_addr;


    function new(
        string name = "axi_monitor",
        uvm_component parent = null
    );

        super.new(name, parent);

        analysis_port = new(
            "analysis_port",
            this
        );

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
                "MONITOR",
                "Virtual AXI interface was not found"
            )

        end

    endfunction


    // -----------------------------------------------------
    // RUN PHASE
    // -----------------------------------------------------

    task run_phase(uvm_phase phase);

        axi_transaction tr;

        forever begin

            @(posedge vif.aclk);

            if (!vif.aresetn)
                continue;


            // ---------------------------------------------
            // Monitor WRITE transaction
            // ---------------------------------------------

            if (
                vif.awvalid &&
                vif.awready &&
                vif.wvalid &&
                vif.wready
            ) begin

                tr = axi_transaction::type_id::create(
                    "write_transaction"
                );

                tr.write = 1'b1;
                tr.addr  = vif.awaddr;
                tr.data  = vif.wdata;

                analysis_port.write(tr);


                `uvm_info(
                    "AXI_MONITOR",
                    $sformatf(
                        "Observed WRITE: addr=0x%02h data=0x%08h",
                        tr.addr,
                        tr.data
                    ),
                    UVM_MEDIUM
                )

            end


            // ---------------------------------------------
            // Capture READ address
            // ---------------------------------------------

            if (vif.arvalid && vif.arready) begin

                pending_read_addr = vif.araddr;

            end


            // ---------------------------------------------
            // Monitor READ response
            // ---------------------------------------------

            if (vif.rvalid && vif.rready) begin

                tr = axi_transaction::type_id::create(
                    "read_transaction"
                );

                tr.write = 1'b0;
                tr.addr  = pending_read_addr;
                tr.data  = vif.rdata;

                analysis_port.write(tr);


                `uvm_info(
                    "AXI_MONITOR",
                    $sformatf(
                        "Observed READ: addr=0x%02h data=0x%08h",
                        tr.addr,
                        tr.data
                    ),
                    UVM_MEDIUM
                )

            end

        end

    endtask

endclass