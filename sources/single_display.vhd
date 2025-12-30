library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity single_display is
    Port ( 
        A : in STD_LOGIC;
        B : in STD_LOGIC;
        C : in STD_LOGIC;
        D : in STD_LOGIC;
        seg : out STD_LOGIC_VECTOR(6 downto 0);
        an : out STD_LOGIC_VECTOR(3 downto 0));
end single_display;

architecture Behavioral of single_display is

begin
    an <= "0111";
    seg(0) <= not((not B and not D) or (not A and C) or (not A and B and D) or (A and not B and not C) or (A and not D) or (B and C));
    seg(1) <= not((not A and not C and not D) or (not A and C and D) or (not B and not D) or (A and not C and D) or (not A and not B));
    seg(2) <= not((not A and B) or (A and not B) or (not C and D) or (not A and not C) or (not A and D));
    seg(3) <= not((B and not C and D) or (not A and not B and not D) or (not B and C and D) or (B and C and not D) or (A and not C));
    seg(4) <= not((not B and not D) or (C and not D) or (A and C) or (A and B));
    seg(5) <= not((not C and not D) or (not A and B and not C) or (B and not D) or (A and not B) or (A and C));
    seg(6) <= not((not B and C) or (A and not B) or (not A and B and not C) or (C and not D) or (A and D));
end Behavioral;
