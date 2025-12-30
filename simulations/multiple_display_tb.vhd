library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.numeric_std.ALL;

entity multiple_display_tb is
end multiple_display_tb;

architecture Behavioral of multiple_display_tb is
    component multiple_display
        Port (
            clk : in STD_LOGIC;
            i0 : in std_logic_vector (3 downto 0);
            i1 : in std_logic_vector (3 downto 0);
            i2 : in std_logic_vector (3 downto 0);
            i3 : in std_logic_vector (3 downto 0);
            an : out std_logic_vector (3 downto 0);
            seg : out std_logic_vector (6 downto 0)
        );
    end component;
    signal clk_tb : std_logic := '0';
    signal seg_tb : std_logic_vector (6 downto 0)  := "0000000";
    signal an_tb : std_logic_vector (3 downto 0) := "0111";
    signal i0_tb : std_logic_vector (3 downto 0) := "0000";
    signal i1_tb : std_logic_vector (3 downto 0) := "1111";
    signal i2_tb : std_logic_vector (3 downto 0) := "0000";
    signal i3_tb : std_logic_vector (3 downto 0) := "0000";
    signal loop_sig : std_logic_vector (3 downto 0) := "0000";
begin
    multiple_display_inst : multiple_display port map (
        clk => clk_tb,
        i0 => i0_tb,
        i1 => i1_tb,
        i2 => i2_tb,
        i3 => i3_tb,
        seg => seg_tb,
        an => an_tb);
    clk_process: process
    begin
        clk_tb <= not clk_tb;
        wait for 1 ps;
    end process clk_process;
    sim_process : process
    begin
        for i in 0 to 15 loop
            loop_sig <= std_logic_vector(to_unsigned(i, 4));
            i0_tb(0) <= loop_sig(0);
            i1_tb(0) <= loop_sig(1);
            i2_tb(0) <= loop_sig(2);
            i3_tb(0) <= loop_sig(3);
            wait for 100 ns;
        end loop;
        for i in 0 to 15 loop
            loop_sig <= std_logic_vector(to_unsigned(i, 4));
            i0_tb(1) <= loop_sig(0);
            i1_tb(1) <= loop_sig(1);
            i2_tb(1) <= loop_sig(2);
            i3_tb(1) <= loop_sig(3);
            wait for 100 ns;
        end loop;
        for i in 0 to 15 loop
            loop_sig <= std_logic_vector(to_unsigned(i, 4));
            i0_tb(2) <= loop_sig(0);
            i1_tb(2) <= loop_sig(1);
            i2_tb(2) <= loop_sig(2);
            i3_tb(2) <= loop_sig(3);
            wait for 100 ns;
        end loop;
        for i in 0 to 15 loop
            loop_sig <= std_logic_vector(to_unsigned(i, 4));
            i0_tb(3) <= loop_sig(0);
            i1_tb(3) <= loop_sig(1);
            i2_tb(3) <= loop_sig(2);
            i3_tb(3) <= loop_sig(3);
            wait for 100 ns;
        end loop;
    end process sim_process;
end Behavioral;
        
        