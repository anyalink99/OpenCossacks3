# Ghidra RPC calibration coverage note
Binary: cossacks.exe; experimental project C:/re/experiments/ghidra-rpc-pilot-20261011/cossacks.gpr
Observed: decompile cossacks.exe 0x0046B978 --timeout 20 reports Function not found, while the frozen native index owns one RET byte at this address and read-bytes matches.
Impact: only 23 of 24 sampled VAs have Ghidra function objects. Diagnosis and strict compile proof for the one-byte procedure use independent native disassembly. No Ghidra writes or source boundary changes were made.
Classification: saved analysis database coverage difference, not confirmed RPC implementation bug. Remaining 23 decompile and all 24 read-bytes requests succeeded.
