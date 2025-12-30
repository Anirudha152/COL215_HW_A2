library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.numeric_std.ALL;

entity clock_tb is
end clock_tb;

architecture tb of clock_tb is
    component clock
        Port (
            clk : in STD_LOGIC;
            an : out std_logic_vector (3 downto 0);
            mux_select : out std_logic_vector (1 downto 0);
            new_clk : out std_logic
        );
    end component;
    signal clk_tb : std_logic := '0';
    signal an_tb : std_logic_vector (3 downto 0)  := "0000";
    signal mux_select_tb : std_logic_vector (1 downto 0) := "00";
    signal new_clk_tb : std_logic := '0';
begin
    single_display_inst : clock port map (
        clk => clk_tb,
        an => an_tb,
        mux_select => mux_select_tb,
        new_clk => new_clk_tb
    );
    clk_process: process
    begin
        clk_tb <= not clk_tb;
        wait for 1 ps;
    end process clk_process;

end tb;
        
        