library ieee;
use ieee.std_logic_1164.all;

-- Ця сутність є шаблоном для симулятора. Не змінюйте імена портів.
entity circuit is
    port (
        clk500Hz: in std_logic;
        sw:       in std_logic_vector(9 downto 0);
        led:      out std_logic_vector(9 downto 0);
        hex0:     out std_logic_vector(6 downto 0);
        hex1:     out std_logic_vector(6 downto 0)
    );
end circuit;

architecture behavior of circuit is
begin
    -- Прямо з'єднуємо кожен перемикач з відповідним світлодіодом.
    led <= sw;
    -- Вимикаємо семисегментні індикатори ('1' - вимкнено).
    hex0 <= (others => '1');
    hex1 <= (others => '1');
end behavior;
