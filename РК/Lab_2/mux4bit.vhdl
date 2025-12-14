    library ieee;
    use ieee.std_logic_1164.all;

    entity mux4bit is
        port (
            sw  : in  std_logic_vector(9 downto 0);
            led : out std_logic_vector(9 downto 0);
            hex0: out std_logic_vector(6 downto 0);
            hex1: out std_logic_vector(6 downto 0) 
        );
    end mux4bit;

    architecture behavior of mux4bit is
        signal A   : std_logic_vector(3 downto 0);
        signal B   : std_logic_vector(3 downto 0);
        signal SEL : std_logic;
        signal Y   : std_logic_vector(3 downto 0);
    begin

        -- Призначаємо входи
        A   <= sw(3 downto 0);   
        B   <= sw(7 downto 4);  
        SEL <= sw(9);           

        -- Реалізація мультиплексора 
        Y <= A when SEL = '0' else
            B;

        -- Виводимо результат на LED
        led(3 downto 0) <= Y;

        -- Решта  вимикаємо
        led(9 downto 4) <= (others => '0');
        hex0 <= (others => '1');
        hex1 <= (others => '1');

    end behavior;
