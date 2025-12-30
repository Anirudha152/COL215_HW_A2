library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use work.mux2;

entity mux4 is
    Port ( A : in std_logic;
           B : in std_logic;
           C : in std_logic;
           D : in std_logic;
           S1 : in std_logic;
           S2 : in std_logic;
           Y : out std_logic);
end mux4;

architecture Behavioral of mux4 is
    component mux2
        Port ( A : in std_logic;
               B : in std_logic;
               S : in std_logic;
               Y : out std_logic);
    end component;
    signal M1 : std_logic;
    signal M2 : std_logic;
begin
    m1_inst : mux2 port map (A => A, B => B, S => S1, Y => M1);
    m2_inst : mux2 port map (A => C, B => D, S => S1, Y => M2);
    mout_inst : mux2 port map (A => M1, B => M2, S => S2, Y => Y);
end Behavioral;
