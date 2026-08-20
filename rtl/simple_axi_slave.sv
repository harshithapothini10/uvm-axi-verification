module simple_axi_slave (
    input  logic        aclk,
    input  logic        aresetn,

    // Write address channel
    input  logic [7:0]  awaddr,
    input  logic        awvalid,
    output logic        awready,

    // Write data channel
    input  logic [31:0] wdata,
    input  logic        wvalid,
    output logic        wready,

    // Write response channel
    output logic [1:0]  bresp,
    output logic        bvalid,
    input  logic        bready,

    // Read address channel
    input  logic [7:0]  araddr,
    input  logic        arvalid,
    output logic        arready,

    // Read data channel
    output logic [31:0] rdata,
    output logic [1:0]  rresp,
    output logic        rvalid,
    input  logic        rready
);

    logic [31:0] mem [0:255];

    integer i;

    assign awready = aresetn && !bvalid;
    assign wready  = aresetn && !bvalid;
    assign arready = aresetn && !rvalid;

    always_ff @(posedge aclk or negedge aresetn) begin

        if (!aresetn) begin

            bvalid <= 1'b0;
            bresp  <= 2'b00;

            rvalid <= 1'b0;
            rresp  <= 2'b00;
            rdata  <= 32'b0;

            for (i = 0; i < 256; i = i + 1)
                mem[i] <= 32'b0;

        end
        else begin

            if (bvalid && bready)
                bvalid <= 1'b0;

            if (awvalid && awready &&
                wvalid && wready) begin

                mem[awaddr] <= wdata;

                bresp  <= 2'b00;
                bvalid <= 1'b1;

            end

            if (rvalid && rready)
                rvalid <= 1'b0;

            if (arvalid && arready) begin

                rdata  <= mem[araddr];
                rresp  <= 2'b00;
                rvalid <= 1'b1;

            end

        end

    end

endmodule