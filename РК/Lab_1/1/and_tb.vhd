library ieee;
use ieee.std_logic_1164.all;

entity and_gate_test_bench is
end entity and_gate_test_bench;

architecture testbench of and_gate_test_bench is
 component and_gate
    port (
        a : in std_logic;
        b : in std_logic;
        y : out std_logic
    );
 end component;

 signal a, b, y : std_logic;

begin
    gate_end: and_gate
        port map (
            a => a,
            b => b,
            y => y
        );
    process begin 
    
    a <= 'X'; b <= 'X'; -- unknown state
    wait for 10 ns;

    a <= '0'; b <= '0';
    wait for 10 ns;

    a <= '0'; b <= '1';
    wait for 10 ns;

    a <= '1'; b <= '0';
    wait for 10 ns;

    a <= '1'; b <= '1';
    wait for 10 ns;

    assert false report "Testbench completed";
    wait;
    
    end process;
end architecture testbench;
