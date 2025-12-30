----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 08.08.2024 14:19:16
-- Design Name: 
-- Module Name: mux2 - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use work.AND_gate;
use work.OR_gate;
use work.NOT_gate;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;
-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity mux2 is
    Port ( A : in std_logic;
           B : in std_logic;
           S : in std_logic;
           Y : out std_logic);
end mux2;

architecture Behavioral of mux2 is
    component AND_gate
        Port ( a : in std_logic;
               b : in std_logic;
               c : out std_logic);  
    end component;
    component OR_gate
        Port ( a : in std_logic;
               b : in std_logic;
               c : out std_logic);
    end component;
    component NOT_gate
        Port ( a : in std_logic;
               c : out std_logic);
    end component;
    signal not_S : std_logic;
    signal and_out1 : std_logic;
    signal and_out2 : std_logic;
begin
    not_gate_inst : NOT_gate port map (a => S, c => not_S);
    and_gate_inst_0 : AND_gate port map (a => A, b => not_S, c => and_out1);
    and_gate_inst_1 : AND_gate port map (a => B, b => S, c => and_out2);
    or_gate_inst: OR_gate port map (a => and_out1, b => and_out2, c => Y);
    

end Behavioral;
