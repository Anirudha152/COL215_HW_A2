library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;
use work.mux4;
use work.clock;
use work.single_display_component;


entity multiple_display is
    Port (
        clk : in STD_LOGIC;
        i0 : in std_logic_vector (3 downto 0);
        i1 : in std_logic_vector (3 downto 0);
        i2 : in std_logic_vector (3 downto 0);
        i3 : in std_logic_vector (3 downto 0);
        an : out std_logic_vector (3 downto 0);
        seg : out std_logic_vector (6 downto 0)
    );
end multiple_display;

architecture Behavioral of multiple_display is
    component mux4
        Port ( A : in std_logic;
             B : in std_logic;
             C : in std_logic;
             D : in std_logic;
             S1 : in std_logic;
             S2 : in std_logic;
             Y : out std_logic);
    end component;
    component clock
        Port ( clk : in STD_LOGIC;
               an : out std_logic_vector (3 downto 0);
               mux_select : out std_logic_vector (1 downto 0);
               new_clk : out std_logic);
    end component;
    component single_display_component is
        Port ( 
            A : in STD_LOGIC;
            B : in STD_LOGIC;
            C : in STD_LOGIC;
            D : in STD_LOGIC;
            seg : out STD_LOGIC_VECTOR(6 downto 0));
    end component;
    signal mux_i0_out : std_logic;
    signal mux_i1_out : std_logic;
    signal mux_i2_out : std_logic;
    signal mux_i3_out : std_logic;
    signal an_sig : std_logic_vector (3 downto 0);
    signal mux_select_sig: std_logic_vector (1 downto 0);
    signal seg_sig : std_logic_vector (6 downto 0);

begin
    clock_signal: clock port map ( clk => clk, an => an_sig, mux_select => mux_select_sig);
    mux_i0_out_sig: mux4 port map ( A => i0(0), B => i0(1), C => i0(2), D => i0(3), S1 => mux_select_sig(0), S2 => mux_select_sig(1), Y => mux_i0_out);
    mux_i1_out_sig: mux4 port map ( A => i1(0), B => i1(1), C => i1(2), D => i1(3), S1 => mux_select_sig(0), S2 => mux_select_sig(1), Y => mux_i1_out);
    mux_i2_out_sig: mux4 port map ( A => i2(0), B => i2(1), C => i2(2), D => i2(3), S1 => mux_select_sig(0), S2 => mux_select_sig(1), Y => mux_i2_out);
    mux_i3_out_sig: mux4 port map ( A => i3(0), B => i3(1), C => i3(2), D => i3(3), S1 => mux_select_sig(0), S2 => mux_select_sig(1), Y => mux_i3_out);
    
    single_display : single_display_component port map ( A => mux_i0_out, B => mux_i1_out, C => mux_i2_out, D => mux_i3_out, seg => seg_sig );
    --Process 3 for anode component clock
    seg <= seg_sig;
    an <= an_sig;
end Behavioral;