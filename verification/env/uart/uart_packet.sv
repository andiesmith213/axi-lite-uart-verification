
// Each uart packet consists of a start bit, 8 data bits, a parity bit and a stop bit
// Parity: the parity type is based of [26:24] of the setup register. The parity type will be randomized within this packet,
//          and the necessary configuration for that parity will be provided to the setup register via the RAL. Whether the
//          parity is good or bad will also be randomized here, to check that the UART will properly handle bad parity.
// Constraints: the spec did not define an constraints on what an individual uart packet could contain. Therefore, no constraints
//              on the packet contents will be applied. However, the packets will be constrained to favor good parity with a weight
//              of 5 and bad parity with a weight of 1. All parity settings will carry the same weight. 

//Create an enum to randomize parity type and parity setting
typedef enum {
    GOOD_PARITY,
    BAD_PARITY
} parity_type_e;

typedef enum {
    ODD_PARITY,
    EVEN_PARITY,
    SPACE_PARITY,
    MARK_PARITY,
    NO_PARITY
} parity_setting_e;

class uart_packet extends uvm_sequence_item;

    //Randomize packet fields
    rand parity_type_e parity_type;
    rand parity_setting_e parity_setting;

    rand logic [7:0] data;
    logic parity_bit;

    //Register object and fields to uvm factory
    `uvm_object_utils_begin(uart_packet)
        `uvm_field_int(data, UVM_ALL_ON)
        `uvm_field_int(parity_bit, UVM_ALL_ON)
        `uvm_field_enum(parity_type_e, parity_type, UVM_ALL_ON)
        `uvm_field_enum(parity_setting_e, parity_setting, UVM_ALL_ON)
    `uvm_object_utils_end

    //constructor method
    function void new(string name = "uart_packet");
        super.new(name);
    endfunction

    //constraints
    constraint parity_type_c { parity_type dist {GOOD_PARITY :- 5, BAD_PARITY :- 1}; }

    //uart_packet methods
    //set_parity(): this method will be used to calulate the value of the parity bit, 
    //determined by the parity type and parity setting
    function logic set_parity ();
        logic calculated_parity;
        int count = 0;  //used to determine how many 1's in the data
        if(parity_setting == ODD_PARITY) begin
            foreach(data[i]) begin
                if(data[i] == 1'b1) count++;
                else count = count;
            end
            //if the remainder of count % 2 == 0: even number of 1's in data
            //if the remainder of count % 2 == 1: odd number of 1's in data
            if(count % 2) begin 
                if(parity_type == GOOD_PARITY) calculated_parity = 1'b0;
                else if(parity_type == BAD_PARITY) calculated_parity = 1'b1;
            end
            else begin 
                if(parity_type == GOOD_PARITY) calculated_parity = 1'b1;
                else if(parity_type == BAD_PARITY) calculated_parity = 1'b0;
            end
        end
        else if(parity_setting == EVEN_PARITY) begin
            foreach(data[i]) begin
                if(data[i] == 1'b1) count++;
                else count = count;
            end
            //if the remainder of count % 2 == 0: even number of 1's in data
            //if the remainder of count % 2 == 1: odd number of 1's in data
            if(count % 2)  begin 
                if(parity_type == GOOD_PARITY) calculated_parity = 1'b1;
                else if(parity_type == BAD_PARITY) calculated_parity = 1'b0;
            end
            else begin 
                if(parity_type == GOOD_PARITY) calculated_parity = 1'b0;
                else if(parity_type == BAD_PARITY) calculated_parity = 1'b1;
            end
        end
        else if(parity_setting == SPACE_PARITY) begin 
                if(parity_type == GOOD_PARITY) calculated_parity = 1'b0;
                else if(parity_type == BAD_PARITY) calculated_parity = 1'b1;
            end
        else if(parity_setting == MARK_PARITY) begin 
                if(parity_type == GOOD_PARITY) calculated_parity = 1'b1;
                else if(parity_type == BAD_PARITY) calculated_parity = 1'b0;
            end
        // else if(parity_setting == NO_PARITY)

        return calculated_parity;
    endfunction

    //call set parity in the post-randomize phase as this data is calculated
    function post_randomize();
        parity_bit = set_parity();
    endfunction
    

endclass