`timescale 1ns/1ns
// Self-checking testbench for controller.v
// Choose the data file with +DATA=<file>  (default: data/practice-data.csv)
module tb_controller;
    reg clk = 0, reset = 1, enable = 0, a = 0, b = 0;
    wire out;

    reg [8*200:1] file, line, extra;
    reg [8*3:1] id;
    integer fd, n, code, row = 1;
    integer r, e, x, y, z;
    integer total = 0, errors = 0, rejected = 0;

    controller dut (.clk(clk), .reset(reset), .enable(enable),
                    .input_a(a), .input_b(b), .out(out));

    always #5 clk = ~clk;

    function is_bit(input integer v);
        is_bit = (v === 0) || (v === 1);
    endfunction

    task check(input [8*40:1] name, input expected);
        begin
            total = total + 1;
            if (out !== expected) errors = errors + 1;
            $display("%0s expected=%b observed=%b %0s", name, expected, out,
                     out === expected ? "PASS" : "FAIL");
        end
    endtask

    // drive on the falling edge, sample just after the rising edge
    task apply(input ir, input ie, input ia, input ib);
        begin
            @(negedge clk);
            reset = ir; enable = ie; a = ia; b = ib;
            @(posedge clk); #1;
        end
    endtask

    initial begin
        $dumpfile("waves.vcd");
        $dumpvars(0, tb_controller);
        if (!$value$plusargs("DATA=%s", file)) file = "data/practice-data.csv";
        fd = $fopen(file, "r");
        if (fd == 0) begin $display("RESULT: FAIL (cannot open %0s)", file); $finish; end
        $display("Data file: %0s", file);
        code = $fgets(line, fd);   // header

        $display("--- Part 1: file-driven cases ---");
        while ($fgets(line, fd)) begin
            row = row + 1;
            n = $sscanf(line, "%3s,%d,%d,%d,%d,%d %s", id, r, e, x, y, z, extra);
            if (n != 6 || !is_bit(r) || !is_bit(e) || !is_bit(x) || !is_bit(y) || !is_bit(z)) begin
                rejected = rejected + 1;
                $display("Line %0d REJECTED: missing, extra or non-binary value", row);
            end else begin
                apply(r[0], e[0], x[0], y[0]);
                $display("%0s reset=%0d enable=%0d a=%0d b=%0d", id, r, e, x, y);
                check(id, z[0]);
            end
        end
        $fclose(fd);
        if (total == 0) $display("No valid cases found in data file");
        code = total;              // number of file cases

        $display("--- Part 2: timing behaviour ---");
        apply(0, 1, 1, 1);
        check("S1 set output high", 1'b1);
        @(negedge clk); reset = 1; #1;
        check("S2 reset before edge, no change", 1'b1);
        @(posedge clk); #1;
        check("S3 reset applied on edge", 1'b0);
        apply(0, 1, 1, 1);
        check("S4 recovers after reset", 1'b1);
        @(negedge clk); enable = 0; #1;
        check("S5 enable low before edge, no change", 1'b1);
        @(posedge clk); #1;
        check("S6 enable low clears on edge", 1'b0);

        $display("File cases=%0d Rejected=%0d Total checks=%0d Errors=%0d",
                 code, rejected, total, errors);
        if (code > 0 && errors == 0 && rejected == 0) $display("RESULT: PASS");
        else $display("RESULT: FAIL");
        $finish;
    end
endmodule

