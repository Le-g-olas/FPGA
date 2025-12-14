# Installing environment

1. [VS Code](https://code.visualstudio.com/download) with [VHDL Extension](https://marketplace.visualstudio.com/items?itemName=puorc.awesome-vhdl)

2. [GHDL v.5.1.1](https://github.com/ghdl/ghdl/releases/tag/v5.1.1)
3. [GtkWave](https://gtkwave.sourceforge.net)

# Generation

```
$env:Path += ";D:\GHDL\bin"
ghdl -a and_gate.vhd
ghdl -a and_tb.vhd
ghdl -e and_gate_test_bench
ghdl -r and_gate_test_bench --vcd=add.vcd

```

# Task:

1. Create description for OR component
2. Create test bench for OR component
3. Simulate OR component
4. Generate waveform for OR component
5. Compare AND and OR components
