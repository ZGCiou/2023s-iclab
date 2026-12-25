# Compile check with Icarus Verilog. lab04 and final-cpu need Synopsys DesignWare,
# lab09 and lab10 need the course interface/package files, so they are not covered.
IV = iverilog -g2012 -DRTL -t null

lint:
	$(IV) lab01-score-calculator/CC.v
	$(IV) lab02-n-queens/QUEEN.v
	$(IV) lab03-subway/SUBWAY.v
	$(IV) lab05-matrix-trace/MMT.v lab05-matrix-trace/sim/sram_model.v
	$(IV) -I lab06-elliptic-curve lab06-elliptic-curve/EC_TOP.v
	$(IV) -I lab07-cdc-async-fifo lab07-cdc-async-fifo/CDC.v
	$(IV) -I lab08-siamese-nn lab08-siamese-nn/SNN.v
	$(IV) lab08-siamese-nn/SNN_wocg.v
	$(IV) midterm-glcm/GLCM.v midterm-glcm/sim/sram_model.v

.PHONY: lint
