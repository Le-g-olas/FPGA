library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity circuit is
    port (
        clk500Hz : in  std_logic;
        key      : in  std_logic_vector(3 downto 0);
        sw       : in  std_logic_vector(9 downto 0);
        led      : out std_logic_vector(9 downto 0);
        hex0     : out std_logic_vector(6 downto 0);
        hex1     : out std_logic_vector(6 downto 0)
    );
end circuit;

architecture description of circuit is
    signal counterclk : integer range 0 to 249 := 0;
    signal counter    : unsigned(7 downto 0) := (others => '0');
    signal clk1Hz     : std_logic := '0';
    signal reset      : std_logic := '0';

    function dec7seg(val: unsigned(3 downto 0)) return std_logic_vector is
    begin
        case val is
            when "0000" => return "1000000";
            when "0001" => return "1111001";
            when "0010" => return "0100100";
            when "0011" => return "0110000";
            when "0100" => return "0011001";
            when "0101" => return "0010010";
            when "0110" => return "0000010";
            when "0111" => return "1111000";
            when "1000" => return "0000000";
            when "1001" => return "0011000";
            when "1010" => return "0001000";
            when "1011" => return "0000011";
            when "1100" => return "1000110";
            when "1101" => return "0100001";
            when "1110" => return "0000110";
            when "1111" => return "0001110";
            when others => return "1111111";
        end case;
    end function;

begin
    led  <= sw;
    hex1 <= dec7seg(counter(7 downto 4));
    hex0 <= dec7seg(counter(3 downto 0));
    reset <= key(0);

    process(clk500Hz)
    begin
        if rising_edge(clk500Hz) then
            if counterclk < 249 then
                counterclk <= counterclk + 1;
            else
                counterclk <= 0;
                clk1Hz <= not clk1Hz;
            end if;
        end if;
    end process;

    process(clk1Hz, reset)
    begin
        if reset = '0' then
            counter <= (others => '0');
        elsif rising_edge(clk1Hz) then
            if sw(1) = '1' then
                if sw(0) = '0' then
                    counter <= counter + 1;
                else
                    counter <= counter - 1;
                end if;
            end if;
        end if;
    end process;

end description;
