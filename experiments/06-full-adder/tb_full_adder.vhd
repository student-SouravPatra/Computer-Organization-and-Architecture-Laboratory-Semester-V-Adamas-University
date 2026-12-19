library ieee;
use ieee.std_logic_1164.all;

entity tb_full_adder is
end entity tb_full_adder;

architecture testbench of tb_full_adder is
    signal A, B, Cin, Sum, Cout : std_logic := '0';
begin
    dut : entity work.full_adder
        port map (A => A, B => B, Cin => Cin, Sum => Sum, Cout => Cout);

    stimulus : process
        procedure check_case (
            constant a_in : in std_logic;
            constant b_in : in std_logic;
            constant cin_in : in std_logic;
            constant s_in : in std_logic;
            constant cout_in : in std_logic
        ) is
        begin
            A <= a_in; B <= b_in; Cin <= cin_in; wait for 10 ns;
            assert (Sum = s_in and Cout = cout_in)
                report "FAIL: full-adder input " &
                       std_logic'image(a_in) & std_logic'image(b_in) & std_logic'image(cin_in)
                severity error;
        end procedure check_case;
    begin
        check_case('0','0','0','0','0');
        check_case('0','0','1','1','0');
        check_case('0','1','0','1','0');
        check_case('0','1','1','0','1');
        check_case('1','0','0','1','0');
        check_case('1','0','1','0','1');
        check_case('1','1','0','0','1');
        check_case('1','1','1','1','1');
        report "PASS: full-adder test completed";
        wait;
    end process stimulus;
end architecture testbench;

