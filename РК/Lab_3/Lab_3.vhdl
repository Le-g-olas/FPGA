library ieee;
use ieee.std_logic_1164.all;

entity Clocked_Logic_Intro is
  port (
        clk500Hz: in std_logic; 
        key:     in std_logic_vector(3 downto 0);
        sw:      in std_logic_vector(9 downto 0);
        led:     out std_logic_vector(9 downto 0);
        hex0:    out std_logic_vector(6 downto 0);
        hex1:    out std_logic_vector(6 downto 0)
);
end entity Clocked_Logic_Intro;
    
architecture RTL of Clocked_Logic_Intro is
  signal r_LED_1 : std_logic := '0';
  signal r_Key_1 : std_logic := '0';
begin
  process(clk500Hz)
  begin
    if rising_edge(clk500Hz) then
      if (key(0) = '1' and r_Key_1 = '0') then  
        r_LED_1 <= not r_LED_1;
    end if;
        r_Key_1 <= key(0);  
    end if;
  end process;

  led(0) <= r_LED_1;

  led(9 downto 1) <= (others => '0');
  hex0 <= (others => '1');  
  hex1 <= (others => '1');  
  
  

end architecture RTL;


