class axi_random_sequence extends uvm_sequence #(axi_transaction);

    `uvm_object_utils(axi_random_sequence)

    function new(string name = "axi_random_sequence");
        super.new(name);
    endfunction


    task body();

        axi_transaction tr;

        repeat (100) begin

            tr = axi_transaction::type_id::create("tr");

            start_item(tr);

            if (!tr.randomize())
                `uvm_error("SEQ", "Transaction randomization failed")

            finish_item(tr);

        end

    endtask

endclass


// ---------------------------------------------------------
// WRITE-ONLY SEQUENCE
// ---------------------------------------------------------

class axi_write_sequence extends uvm_sequence #(axi_transaction);

    `uvm_object_utils(axi_write_sequence)

    function new(string name = "axi_write_sequence");
        super.new(name);
    endfunction


    task body();

        axi_transaction tr;

        repeat (20) begin

            tr = axi_transaction::type_id::create("tr");

            start_item(tr);

            if (!tr.randomize() with {
                write == 1;
            })
                `uvm_error(
                    "WRITE_SEQ",
                    "Write transaction randomization failed"
                )

            finish_item(tr);

        end

    endtask

endclass


// ---------------------------------------------------------
// READ-ONLY SEQUENCE
// ---------------------------------------------------------

class axi_read_sequence extends uvm_sequence #(axi_transaction);

    `uvm_object_utils(axi_read_sequence)

    function new(string name = "axi_read_sequence");
        super.new(name);
    endfunction


    task body();

        axi_transaction tr;

        repeat (20) begin

            tr = axi_transaction::type_id::create("tr");

            start_item(tr);

            if (!tr.randomize() with {
                write == 0;
            })
                `uvm_error(
                    "READ_SEQ",
                    "Read transaction randomization failed"
                )

            finish_item(tr);

        end

    endtask

endclass