- parameter, `define定义状态

- if, for, case都只能在always中使用

  - for中interger或者reg

  - case语法

    ```
    case(type):
    	S1: begin
    	end
    	default: begin
    	end
    endcase

- 同步复位和异步复位

  - 同步复位

  ```
  always@(posedge clk) begin
  	if (reset) begin
  	end
  end
  ```

  - 异步复位

    ```
    always@(posedge clk of posedge reset) begin
    	if(reset) begin
    	end
    end
    ```

- 符号数处理

  - $signed(a) 视为符号数， a视为无符号数

  - 表达式符号决定：从内到外 eg. a + $signed(b) 强转为无符号

    **特别的：三目表达式中同时有符号与无符号运算，视为无符号**

    eg. assign result = boolean ? a : $signed(b) >>> 1;   (wrong)   

    ​      (b视为无符号数最高位符号位为0而不是补1，应单独用temp存储)

- reg [31:0] Array[0:1023]: 定义一个1024个32位元素的数组

  reg [7:0] num:  num[4:2] 取数的[4:2]位

- 拼接运算符(增加位宽)

  - 形式：
    - {1, 0, 2'b10} = 1010 
    - {{3{a, b}}, c} = abababc	
- 用途：reg[15:0] a
  
  - 符号扩展：{{16{a[15]}}, a}
    - 零扩展： {{16{1'b0}}, a}  **表达式含有常数一定标注位宽，否则默认32位**
  

