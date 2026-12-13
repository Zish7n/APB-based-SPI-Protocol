class scoreboard extends uvm_scoreboard;

	`uvm_component_utils(scoreboard)
	
	uvm_tlm_analysis_fifo #(apb_xtn) apb_fifo;
	uvm_tlm_analysis_fifo #(spi_xtn) spi_fifo;
	
	extern function new(string name = "scoreboard", uvm_component parent);
endclass

function scoreboard::new(string name = "scoreboard", uvm_component parent);
	super.new(name, parent);
	apb_fifo = new("apb_fifo", this);
	spi_fifo = new("spi_fifo", this);
endfunction
