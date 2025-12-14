library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity calc_tb is

end calc_tb;

architecture Behavioral of calc_tb is

    
    component calculator
        Port (  
            clk      : in  STD_LOGIC;
            rst      : in  STD_LOGIC;
            data_in  : in  STD_LOGIC_VECTOR (3 downto 0);
            alu_op   : in  STD_LOGIC_VECTOR (1 downto 0);
            load_en  : in  STD_LOGIC;
            result   : out STD_LOGIC_VECTOR (3 downto 0)
        );
    end component;


    signal clk      : STD_LOGIC := '0';
    signal rst      : STD_LOGIC := '0';
    signal data_in  : STD_LOGIC_VECTOR (3 downto 0) := (others => '0');
    signal alu_op   : STD_LOGIC_VECTOR (1 downto 0) := "00";
    signal load_en  : STD_LOGIC := '0';
    signal result   : STD_LOGIC_VECTOR (3 downto 0);

    
    constant clk_period : time := 10 ns;

begin

    uut: calculator Port Map (
        clk      => clk,
        rst      => rst,
        data_in  => data_in,
        alu_op   => alu_op,
        load_en  => load_en,
        result   => result
    );

    clk_process :process
    begin
        clk <= '0';
        wait for clk_period/2;
        clk <= '1';
        wait for clk_period/2;
    end process;

    stim_proc: process
    begin
        rst <= '1';
        wait for 20 ns;
        rst <= '0';
        wait for 10 ns;

        alu_op <= "00";      
        data_in <= "0011";   
        load_en <= '1';      
        wait for clk_period;

        
        data_in <= "0010";   
        wait for clk_period;

        load_en <= '0';
        data_in <= "0100";
        wait for clk_period; 
        
        
        load_en <= '1';

       
        alu_op <= "01";      
        data_in <= "0010";   
        wait for clk_period;

       
        alu_op <= "10";      
        data_in <= "0110";   
        load_en <= '0'; 
        wait for clk_period;

        load_en <= '1';
        

        rst <= '1';
        wait for 20 ns;
        rst <= '0';
        wait for 10 ns;
        
        load_en <= '1';
        alu_op <= "11";      
        data_in <= "0001";
        wait for clk_period;
        
        
        wait;
    end process;

end Behavioral;