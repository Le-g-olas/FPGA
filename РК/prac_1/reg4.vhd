library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity reg4 is
    Port (
        clk : in  STD_LOGIC;
        rst : in  STD_LOGIC;
        en  : in  STD_LOGIC;
        D   : in  STD_LOGIC_VECTOR (3 downto 0);
        Q   : out STD_LOGIC_VECTOR (3 downto 0)
    );
end reg4;

architecture Behavioral of reg4 is  
begin
    process (clk, rst)
    begin
        
        if rst = '1' then
            Q <= "0000";
        
        elsif rising_edge(clk) then
            if en = '1' then
                Q <= D; 
            end if;
            
        end if;
    end process;
end Behavioral;