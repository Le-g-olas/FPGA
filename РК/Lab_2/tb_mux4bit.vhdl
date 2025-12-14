library ieee;
use ieee.std_logic_1164.all;

entity tb_mux4bit is
end tb_mux4bit;

architecture sim of tb_mux4bit is
    -- Компонент, який ми тестуємо
    component mux4bit is
        port (
            sw  : in  std_logic_vector(9 downto 0);
            led : out std_logic_vector(9 downto 0);
            hex0: out std_logic_vector(6 downto 0);
            hex1: out std_logic_vector(6 downto 0)
        );
    end component;

    -- Сигнали для з’єднання з тестованим модулем
    signal sw   : std_logic_vector(9 downto 0) := (others => '0');
    signal led  : std_logic_vector(9 downto 0);
    signal hex0 : std_logic_vector(6 downto 0);
    signal hex1 : std_logic_vector(6 downto 0);

begin
    -- Підключаємо DUT (Device Under Test)
    uut: mux4bit
        port map (
            sw   => sw,
            led  => led,
            hex0 => hex0,
            hex1 => hex1
        );

    -- Процес стимулів
    stim_proc: process
    begin
        -- Тест 1: SEL=0, перевіряємо A
        sw(9) <= '0';          -- SEL=0
        sw(3 downto 0) <= "1010"; -- A=1010
        sw(7 downto 4) <= "0101"; -- B=0101
        wait for 100 ns;

        -- Тест 2: SEL=1, перевіряємо B
        sw(9) <= '1';          
        wait for 100 ns;

        -- Тест 3: інші значення A і B
        sw(9) <= '0';
        sw(3 downto 0) <= "1111"; -- A=1111
        sw(7 downto 4) <= "0000"; -- B=0000
        wait for 100 ns;

        sw(9) <= '1';
        wait for 100 ns;

        -- Тест завершено
        wait;
    end process;

end sim;
