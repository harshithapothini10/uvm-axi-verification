`timescale 1ns/1ps


module tb_top;


    import uvm_pkg::*;
    import axi_pkg::*;


    // -----------------------------------------------------
    // CLOCK
    // -----------------------------------------------------

    logic clk;


    // -----------------------------------------------------
    // AXI INTERFACE
    // -----------------------------------------------------

    axi_if axi(clk);


    // -----------------------------------------------------
    // DUT
    // -----------------------------------------------------

    simple_axi_slave dut (

        .aclk       (clk),

        .aresetn    (axi.aresetn),


        // Write Address Channel
        .awaddr     (axi.awaddr),
        .awvalid    (axi.awvalid),
        .awready    (axi.awready),


        // Write Data Channel
        .wdata      (axi.wdata),
        .wvalid     (axi.wvalid),
        .wready     (axi.wready),


        // Write Response Channel
        .bresp      (axi.bresp),
        .bvalid     (axi.bvalid),
        .bready     (axi.bready),


        // Read Address Channel
        .araddr     (axi.araddr),
        .arvalid    (axi.arvalid),
        .arready    (axi.arready),


        // Read Data Channel
        .rdata      (axi.rdata),
        .rresp      (axi.rresp),
        .rvalid     (axi.rvalid),
        .rready     (axi.rready)

    );


    // -----------------------------------------------------
    // ASSERTIONS
    // -----------------------------------------------------

    axi_assertions axi_sva (
        .axi(axi)
    );


    // -----------------------------------------------------
    // CLOCK GENERATION
    //
    // 10 ns period = 100 MHz
    // -----------------------------------------------------

    initial begin

        clk = 1'b0;

        forever begin

            #5;
            clk = ~clk;

        end

    end


    // -----------------------------------------------------
    // RESET GENERATION
    // -----------------------------------------------------

    initial begin

        axi.aresetn = 1'b0;

        repeat (5)
            @(posedge clk);

        axi.aresetn = 1'b1;


        $display(
            "=========================================="
        );

        $display(
            "AXI RESET RELEASED"
        );

        $display(
            "=========================================="
        );

    end


    // -----------------------------------------------------
    // CONFIGURE UVM AND START TEST
    // -----------------------------------------------------

    initial begin

        uvm_config_db#(
            virtual axi_if
        )::set(
            null,
            "*",
            "vif",
            axi
        );


        run_test(
            "axi_test"
        );

    end


    // -----------------------------------------------------
    // WAVEFORM DUMP
    //
    // Useful with EDA Playground / EPWave
    // -----------------------------------------------------

    initial begin

        $dumpfile(
            "dump.vcd"
        );

        $dumpvars(
            0,
            tb_top
        );

    end


endmodule