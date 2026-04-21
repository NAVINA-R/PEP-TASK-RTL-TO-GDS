# RTL Script to run Basic Synthesis Flow
set_db init_lib_search_path /home/install/FOUNDRY/digital/90nm/dig/lib   
set_db hdl_search_path /home/systempep/Documents/task
set_db library slow.lib
read_hdl seq_circuit.v
elaborate 
read_sdc /home/systempep/Documents/task/constraints_sdc.sdc
set_db syn_generic_effort medium
syn_generic
set_db syn_map_effort medium
syn_map
set_db syn_opt_effort medium
syn_opt


write_hdl > task_netlist.v
write_sdc > task_block.sdc
report_area > task_area.rep
report_gates > task_gate.rep
report_power > task_power.rep
report_timing > task_timing.rep
gui_show


