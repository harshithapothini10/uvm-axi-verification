interface axi_if(input logic aclk);

    logic aresetn;

    logic [7:0] awaddr;
    logic       awvalid;
    logic       awready;

    logic [31:0] wdata;
    logic        wvalid;
    logic        wready;

    logic [1:0] bresp;
    logic       bvalid;
    logic       bready;

    logic [7:0] araddr;
    logic       arvalid;
    logic       arready;

    logic [31:0] rdata;
    logic [1:0]  rresp;
    logic        rvalid;
    logic        rready;

endinterface