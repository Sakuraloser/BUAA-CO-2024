----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    16:34:32 10/04/2024 
-- Design Name: 
-- Module Name:    expr - Behavioral 
-- Project Name: 
-- Target Devices: 
-- Tool versions: 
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

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx primitives in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity expr is
    Port ( clk : in  STD_LOGIC;
           clr : in  STD_LOGIC;
           in : in  STD_LOGIC_VECTOR (7 downto 0);
           out : out  STD_LOGIC);
end expr;

architecture Behavioral of expr is

begin


end Behavioral;

