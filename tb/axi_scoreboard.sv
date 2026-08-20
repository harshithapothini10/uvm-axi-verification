class axi_scoreboard extends uvm_scoreboard;

    `uvm_component_utils(axi_scoreboard)

    uvm_analysis_imp #(
        axi_transaction,
        axi_scoreboard
    ) analysis_export;


    bit [31:0] reference_memory [0:255];

    int write_count;
    int read_count;
    int pass_count;
    int fail_count;


    function new(
        string name = "axi_scoreboard",
        uvm_component parent = null
    );

        super.new(name, parent);

        analysis_export = new(
            "analysis_export",
            this
        );

    endfunction


    // -----------------------------------------------------
    // BUILD PHASE
    // -----------------------------------------------------

    function void build_phase(uvm_phase phase);

        super.build_phase(phase);

        foreach (reference_memory[i])
            reference_memory[i] = 32'h00000000;

        write_count = 0;
        read_count  = 0;
        pass_count  = 0;
        fail_count  = 0;

    endfunction


    // -----------------------------------------------------
    // RECEIVE TRANSACTION FROM MONITOR
    // -----------------------------------------------------

    function void write(axi_transaction tr);

        if (tr.write) begin

            write_count++;

            reference_memory[tr.addr] = tr.data;


            `uvm_info(
                "AXI_SCOREBOARD",
                $sformatf(
                    "REFERENCE WRITE: addr=0x%02h data=0x%08h",
                    tr.addr,
                    tr.data
                ),
                UVM_LOW
            )

        end

        else begin

            read_count++;

            if (
                reference_memory[tr.addr] === tr.data
            ) begin

                pass_count++;

                `uvm_info(
                    "AXI_SCOREBOARD",
                    $sformatf(
                        "READ PASS: addr=0x%02h expected=0x%08h actual=0x%08h",
                        tr.addr,
                        reference_memory[tr.addr],
                        tr.data
                    ),
                    UVM_LOW
                )

            end

            else begin

                fail_count++;

                `uvm_error(
                    "AXI_SCOREBOARD",
                    $sformatf(
                        "READ FAIL: addr=0x%02h expected=0x%08h actual=0x%08h",
                        tr.addr,
                        reference_memory[tr.addr],
                        tr.data
                    )
                )

            end

        end

    endfunction


    // -----------------------------------------------------
    // FINAL REPORT
    // -----------------------------------------------------

    function void report_phase(uvm_phase phase);

        super.report_phase(phase);

        `uvm_info(
            "AXI_SCOREBOARD",
            "==========================================",
            UVM_NONE
        )

        `uvm_info(
            "AXI_SCOREBOARD",
            "          AXI SCOREBOARD SUMMARY",
            UVM_NONE
        )

        `uvm_info(
            "AXI_SCOREBOARD",
            "==========================================",
            UVM_NONE
        )

        `uvm_info(
            "AXI_SCOREBOARD",
            $sformatf(
                "Total Writes : %0d",
                write_count
            ),
            UVM_NONE
        )

        `uvm_info(
            "AXI_SCOREBOARD",
            $sformatf(
                "Total Reads  : %0d",
                read_count
            ),
            UVM_NONE
        )

        `uvm_info(
            "AXI_SCOREBOARD",
            $sformatf(
                "Read PASS    : %0d",
                pass_count
            ),
            UVM_NONE
        )

        `uvm_info(
            "AXI_SCOREBOARD",
            $sformatf(
                "Read FAIL    : %0d",
                fail_count
            ),
            UVM_NONE
        )

        `uvm_info(
            "AXI_SCOREBOARD",
            "==========================================",
            UVM_NONE
        )

    endfunction

endclass