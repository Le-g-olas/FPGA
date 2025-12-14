library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity lab_main is
    port (
        clk500Hz : in  std_logic;
        key      : in  std_logic_vector(3 downto 0);
        sw       : in  std_logic_vector(9 downto 0);
        led      : out std_logic_vector(9 downto 0);
        hex0     : out std_logic_vector(6 downto 0);
        hex1     : out std_logic_vector(6 downto 0)
    );
end entity lab_main;

architecture structural of lab_main is

    component mux_4bit_2to1
        port (
            a_in  : in  std_logic_vector(3 downto 0);
            b_in  : in  std_logic_vector(3 downto 0);
            sel   : in  std_logic;
            y_out : out std_logic_vector(3 downto 0)
        );
    end component;

    component decoder_7seg
        port (
            bin_in  : in  std_logic_vector(3 downto 0);
            seg_out : out std_logic_vector(6 downto 0)
        );
    end component;

    signal mux_output : std_logic_vector(3 downto 0) := (others => '0');
    signal tens       : std_logic_vector(3 downto 0) := (others => '0');
    signal ones       : std_logic_vector(3 downto 0) := (others => '0');

begin

    MUX1: mux_4bit_2to1
        port map (
            a_in  => sw(3 downto 0),
            b_in  => sw(7 downto 4),
            sel   => sw(9),
            y_out => mux_output
        );

    process(mux_output)
    begin
        
        if mux_output <= "1001" then  
   
         tens <= "0000";
         ones <= mux_output;
    else                                
        tens <= "0001";
        ones <= std_logic_vector(unsigned(mux_output) - 10);
    end if;
    end process;

    DEC0: decoder_7seg
        port map (
            bin_in  => ones,
            seg_out => hex0
        );

    DEC1: decoder_7seg
        port map (
            bin_in  => tens,
            seg_out => hex1
        );

  
    led(3 downto 0) <= sw(3 downto 0) when sw(9) = '0' else (others => '0');
    led(7 downto 4) <= sw(7 downto 4) when sw(9) = '1' else (others => '0');
    led(9 downto 8) <= (others => '0');

end architecture structural;


library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity mux_4bit_2to1 is
    port (
        a_in  : in  std_logic_vector(3 downto 0);
        b_in  : in  std_logic_vector(3 downto 0);
        sel   : in  std_logic;
        y_out : out std_logic_vector(3 downto 0)
    );
end entity mux_4bit_2to1;

architecture rtl of mux_4bit_2to1 is
begin
    y_out <= a_in when sel = '0' else b_in;
end architecture rtl;

--process(mux_output)
--begin
--    if unsigned(mux_output) <= 9 then  -- якщо число 0..9
--        tens <= "0000";
--        ones <= mux_output;
--    else                                -- якщо число 10..15
--        tens <= "0001";
--       ones <= std_logic_vector(unsigned(mux_output) - 10);
--    end if;
--end process;
library ieee;
use ieee.std_logic_1164.all;

entity decoder_7seg is
    port (
        bin_in  : in  std_logic_vector(3 downto 0);
        seg_out : out std_logic_vector(6 downto 0)
    );
end entity decoder_7seg;

architecture rtl of decoder_7seg is
begin
    process(bin_in)
    begin
        case bin_in is
            when "0000" => seg_out <= "1000000";
            when "0001" => seg_out <= "1111001";
            when "0010" => seg_out <= "0100100";
            when "0011" => seg_out <= "0110000";
            when "0100" => seg_out <= "0011001";
            when "0101" => seg_out <= "0010010";
            when "0110" => seg_out <= "0000010";
            when "0111" => seg_out <= "1111000";
            when "1000" => seg_out <= "0000000";
            when "1001" => seg_out <= "0010000";
            when others => seg_out <= "1111111";
        end case;
    end process;
end architecture rtl;

