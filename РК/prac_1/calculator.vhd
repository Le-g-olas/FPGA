library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity calculator is
    Port (
        clk      : in  STD_LOGIC;
        rst      : in  STD_LOGIC;
        data_in  : in  STD_LOGIC_VECTOR (3 downto 0);
        alu_op   : in  STD_LOGIC_VECTOR (1 downto 0);
        load_en  : in  STD_LOGIC;
        result   : out STD_LOGIC_VECTOR (3 downto 0)
    );
end calculator;

architecture Structural of calculator is

   
    signal alu_result_signal : STD_LOGIC_VECTOR (3 downto 0); 
    signal acc_out_signal    : STD_LOGIC_VECTOR (3 downto 0); 

    component alu
        Port (
            A      : in  STD_LOGIC_VECTOR (3 downto 0);
            B      : in  STD_LOGIC_VECTOR (3 downto 0);
            alu_op : in  STD_LOGIC_VECTOR (1 downto 0);
            Y      : out STD_LOGIC_VECTOR (3 downto 0)
        );
    end component;

    component reg4
        Port (
            clk : in  STD_LOGIC;
            rst : in  STD_LOGIC;
            en  : in  STD_LOGIC;
            D   : in  STD_LOGIC_VECTOR (3 downto 0);
            Q   : out STD_LOGIC_VECTOR (3 downto 0)
        );
    end component;

begin

    
    U_ALU: alu Port Map (
        A      => acc_out_signal,
        B      => data_in,
        alu_op => alu_op,
        Y      => alu_result_signal
    );

    U_REG: reg4 Port Map (
        clk => clk,
        rst => rst,
        en  => load_en,      
        D   => alu_result_signal,
        Q   => acc_out_signal
    );

 
    result <= acc_out_signal;

end Structural;