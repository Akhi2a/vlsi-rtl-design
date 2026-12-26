module reminder_controller ( 

    input clk, 
    input rst, 
    input  [10:0] start_time, 
    input  [10:0] end_time, 
    input  [10:0] current_time, 
    input device_carried, 
    output reminder_enable); 

	parameter IDLE               = 2'b00, 
			  DEVICE_CARRIED     = 2'b01, 
			  DEVICE_NOT_CARRIED = 2'b10;  

	reg [1:0] state, next_state; 

// Sequential state register 

	always@(posedge clk or posedge rst) 
		begin
			if (rst) 
				state <= IDLE; 
			else 
				state <= next_state; 
		end 

// Next-state logic 

	always@(*) 
		begin 
				next_state = state; 
			case (state) 
					IDLE:
						begin 
							if ((current_time >= start_time) && (current_time < end_time))
								begin 
									if (device_carried) 
										next_state = DEVICE_CARRIED; 
									else 
										next_state = DEVICE_NOT_CARRIED; 
								end 
							else 
								begin 
									next_state = IDLE; 
								end
						end 
				    DEVICE_CARRIED:
							begin 
								if (current_time >= end_time) 
									next_state = IDLE; 
								else if (!device_carried) 
									next_state = DEVICE_NOT_CARRIED; 
								else 
									next_state = DEVICE_CARRIED; 
							end 
					DEVICE_NOT_CARRIED:
								begin 
									if (current_time >= end_time) 
										next_state = IDLE; 
									else if (device_carried) 
										next_state = DEVICE_CARRIED; 
									else 
										next_state = DEVICE_NOT_CARRIED; 

								end 
					default: 
						begin 
							next_state = IDLE; 
						end 

			endcase 

		end   
// Output logic 
	assign reminder_enable = (state == DEVICE_NOT_CARRIED); 
endmodule
