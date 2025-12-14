library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity alu is
    Port (
        A      : in  STD_LOGIC_VECTOR (3 downto 0);
        B      : in  STD_LOGIC_VECTOR (3 downto 0);
        alu_op : in  STD_LOGIC_VECTOR (1 downto 0);
        Y      : out STD_LOGIC_VECTOR (3 downto 0)
    );
end alu;

architecture Behavioral of alu is
begin
    process (A, B, alu_op)
    begin
        case alu_op is
            when "00" => -- ADD: Y = A + B 
                Y <= std_logic_vector(unsigned(A) + unsigned(B));
            when "01" => -- SUB: Y = A - B 
                Y <= std_logic_vector(unsigned(A) - unsigned(B));
            when "10" => -- AND: Y = A and B 
                Y <= A and B;
            when "11" => -- OR: Y = A or B 
                Y <= A or B;
            when others =>
                Y <= (others => '0');
        end case;
    end process;
end Behavioral;