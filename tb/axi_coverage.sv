class axi_coverage extends uvm_subscriber #(axi_transaction);

    `uvm_component_utils(axi_coverage)

    bit        sampled_write;
    bit [7:0]  sampled_addr;
    bit [31:0] sampled_data;


    // -----------------------------------------------------
    // COVERGROUP
    // -----------------------------------------------------

    covergroup axi_covergroup;

        option.per_instance = 1;


        operation_cp : coverpoint sampled_write {

            bins READ  = {0};
            bins WRITE = {1};

        }


        address_cp : coverpoint sampled_addr {

            bins LOW = {
                [8'h00:8'h3F]
            };

            bins MID_LOW = {
                [8'h40:8'h7F]
            };

            bins MID_HIGH = {
                [8'h80:8'hBF]
            };

            bins HIGH = {
                [8'hC0:8'hFF]
            };

        }


        data_cp : coverpoint sampled_data {

            bins ZERO = {
                32'h00000000
            };

            bins LOW_VALUES = {
                [32'h00000001:32'h0000FFFF]
            };

            bins MID_VALUES = {
                [32'h00010000:32'h7FFFFFFF]
            };

            bins HIGH_VALUES = {
                [32'h80000000:32'hFFFFFFFE]
            };

            bins ALL_ONES = {
                32'hFFFFFFFF
            };

        }


        operation_address_cross :
            cross operation_cp, address_cp;

    endgroup


    function new(
        string name = "axi_coverage",
        uvm_component parent = null
    );

        super.new(name, parent);

        axi_covergroup = new();

    endfunction


    // -----------------------------------------------------
    // SAMPLE TRANSACTION
    // -----------------------------------------------------

    function void write(axi_transaction t);

        sampled_write = t.write;
        sampled_addr  = t.addr;
        sampled_data  = t.data;

        axi_covergroup.sample();


        `uvm_info(
            "AXI_COVERAGE",
            $sformatf(
                "Coverage sample: operation=%s addr=0x%02h",
                t.write ? "WRITE" : "READ",
                t.addr
            ),
            UVM_HIGH
        )

    endfunction

endclass