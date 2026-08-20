class axi_transaction extends uvm_sequence_item;

    rand bit        write;
    rand bit [7:0]  addr;
    rand bit [31:0] data;

    constraint valid_address {
        addr inside {[0:255]};
    }

    `uvm_object_utils_begin(axi_transaction)
        `uvm_field_int(write, UVM_ALL_ON)
        `uvm_field_int(addr,  UVM_ALL_ON)
        `uvm_field_int(data,  UVM_ALL_ON)
    `uvm_object_utils_end

    function new(string name = "axi_transaction");
        super.new(name);
    endfunction

endclass