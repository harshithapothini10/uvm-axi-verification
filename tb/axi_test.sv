class axi_test extends uvm_test;

    `uvm_component_utils(axi_test)

    axi_env env;


    function new(
        string name = "axi_test",
        uvm_component parent = null
    );

        super.new(name, parent);

    endfunction


    // -----------------------------------------------------
    // BUILD PHASE
    // -----------------------------------------------------

    function void build_phase(uvm_phase phase);

        super.build_phase(phase);

        env =
            axi_env::type_id::create(
                "env",
                this
            );

    endfunction


    // -----------------------------------------------------
    // RUN PHASE
    // -----------------------------------------------------

    task run_phase(uvm_phase phase);

        axi_random_sequence random_seq;
        axi_write_sequence  write_seq;
        axi_read_sequence   read_seq;


        phase.raise_objection(this);


        `uvm_info(
            "AXI_TEST",
            "Starting AXI write sequence",
            UVM_LOW
        )


        write_seq =
            axi_write_sequence::type_id::create(
                "write_seq"
            );

        write_seq.start(
            env.agent.sequencer
        );


        `uvm_info(
            "AXI_TEST",
            "Starting AXI read sequence",
            UVM_LOW
        )


        read_seq =
            axi_read_sequence::type_id::create(
                "read_seq"
            );

        read_seq.start(
            env.agent.sequencer
        );


        `uvm_info(
            "AXI_TEST",
            "Starting constrained-random sequence",
            UVM_LOW
        )


        random_seq =
            axi_random_sequence::type_id::create(
                "random_seq"
            );

        random_seq.start(
            env.agent.sequencer
        );


        // Allow pending transactions to complete
        #100ns;


        phase.drop_objection(this);

    endtask

endclass