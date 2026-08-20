module axi_assertions (
    axi_if axi
);


    // -----------------------------------------------------
    // WRITE ADDRESS STABILITY
    //
    // If AWVALID is asserted but AWREADY is not asserted,
    // AWADDR must remain stable.
    // -----------------------------------------------------

    property awaddr_stable_property;

        @(posedge axi.aclk)

        disable iff (!axi.aresetn)

        axi.awvalid &&
        !axi.awready

        |=> $stable(axi.awaddr);

    endproperty


    AWADDR_STABLE_ASSERTION:

    assert property (
        awaddr_stable_property
    )

    else
        $error(
            "SVA ERROR: AWADDR changed while waiting for AWREADY"
        );


    // -----------------------------------------------------
    // WRITE DATA STABILITY
    // -----------------------------------------------------

    property wdata_stable_property;

        @(posedge axi.aclk)

        disable iff (!axi.aresetn)

        axi.wvalid &&
        !axi.wready

        |=> $stable(axi.wdata);

    endproperty


    WDATA_STABLE_ASSERTION:

    assert property (
        wdata_stable_property
    )

    else
        $error(
            "SVA ERROR: WDATA changed while waiting for WREADY"
        );


    // -----------------------------------------------------
    // READ ADDRESS STABILITY
    // -----------------------------------------------------

    property araddr_stable_property;

        @(posedge axi.aclk)

        disable iff (!axi.aresetn)

        axi.arvalid &&
        !axi.arready

        |=> $stable(axi.araddr);

    endproperty


    ARADDR_STABLE_ASSERTION:

    assert property (
        araddr_stable_property
    )

    else
        $error(
            "SVA ERROR: ARADDR changed while waiting for ARREADY"
        );


    // -----------------------------------------------------
    // RESET RESPONSE CHECK
    //
    // During reset, response-valid signals should be low.
    // -----------------------------------------------------

    property reset_response_property;

        @(posedge axi.aclk)

        !axi.aresetn

        |-> (
            !axi.bvalid &&
            !axi.rvalid
        );

    endproperty


    RESET_RESPONSE_ASSERTION:

    assert property (
        reset_response_property
    )

    else
        $error(
            "SVA ERROR: AXI response active during reset"
        );


    // -----------------------------------------------------
    // WRITE RESPONSE SHOULD EVENTUALLY APPEAR
    // -----------------------------------------------------

    property write_response_property;

        @(posedge axi.aclk)

        disable iff (!axi.aresetn)

        (
            axi.awvalid &&
            axi.awready &&
            axi.wvalid &&
            axi.wready
        )

        |-> ##[1:5] axi.bvalid;

    endproperty


    WRITE_RESPONSE_ASSERTION:

    assert property (
        write_response_property
    )

    else
        $error(
            "SVA ERROR: Write response was not generated"
        );


    // -----------------------------------------------------
    // READ RESPONSE SHOULD EVENTUALLY APPEAR
    // -----------------------------------------------------

    property read_response_property;

        @(posedge axi.aclk)

        disable iff (!axi.aresetn)

        (
            axi.arvalid &&
            axi.arready
        )

        |-> ##[1:5] axi.rvalid;

    endproperty


    READ_RESPONSE_ASSERTION:

    assert property (
        read_response_property
    )

    else
        $error(
            "SVA ERROR: Read response was not generated"
        );


endmodule