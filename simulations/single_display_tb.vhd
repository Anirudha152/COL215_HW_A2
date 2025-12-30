library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.numeric_std.ALL;

entity single_display_tb is
end single_display_tb;

architecture tb of single_display_tb is
    component single_display
        Port ( 
            A : in STD_LOGIC;
            B : in STD_LOGIC;
            C : in STD_LOGIC;
            D : in STD_LOGIC;
            seg : out STD_LOGIC_VECTOR(6 downto 0);
            an : out STD_LOGIC_VECTOR(3 downto 0));
    end component;
    signal bits_tb : std_logic_vector (3 downto 0) := "0000";
    signal seg_tb : std_logic_vector (6 downto 0)  := "0000000";
    signal an_tb : std_logic_vector (3 downto 0) := "0111";
begin
    single_display_inst : single_display port map (
        A => bits_tb(0),
        B => bits_tb(1),
        C => bits_tb(2),
        D => bits_tb(3),
        seg => seg_tb,
        an => an_tb);
    process
    begin
        for i in 0 to 15 loop
            bits_tb <= std_logic_vector(to_unsigned(i, 4));
            wait for 20 ns;
        end loop;
        wait;
    end process;
end tb;
        
        