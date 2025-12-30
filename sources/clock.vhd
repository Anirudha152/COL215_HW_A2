library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity clock is
    Port (
        clk : in STD_LOGIC;
        an : out std_logic_vector (3 downto 0);
        mux_select : out std_logic_vector (1 downto 0);
        new_clk : out std_logic
    );
end clock;

architecture Behavioral of clock is
    constant N : integer := 100000;-- <need to select correct value>
    signal counter : integer := 0;
    signal mux_counter: std_logic_vector (1 downto 0) := "00";
    signal new_clk_sig : STD_LOGIC := '0';

begin
    --Process 1 for dividing the clock from 100 Mhz to 1Khz - 60hz
    process(clk)
    begin
        if rising_edge(clk) then
            if counter < N then
                counter <= counter + 1;
            else
                new_clk_sig <= not new_clk_sig;
                counter <= 0;
            end if;
        end if;
    end process;
    new_clk <= new_clk_sig;
    --Process 2 for mux select signal
    process(new_clk_sig)
    begin
        if rising_edge(new_clk_sig) then
            mux_counter <= mux_counter + 1;
        end if;
    end process;
    mux_select <= mux_counter;
    --Process 3 for anode signal
    process(new_clk_sig)
    begin
        case mux_counter is
            when "00" => an <= "0111";
            when "01" => an <= "1011";
            when "10" => an <= "1101";
            when "11" => an <= "1110";
            when others => an  <= "0111";
        end case;
    end process;
end Behavioral;