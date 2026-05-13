# MIPSnotice

- 求二维数组的下标：%i * n + %j (n为二维数组的列数，不是行数)

- data声明：

  - .word 数字  ten：.word 10
  - .space 数组 
  - .asciiz 字符串

- 函数调用用jal，函数返回jr $ra

- 递归函数：

  - 用一个寄存器存储变量，函数执行过程只在开始压入栈并更新变量值($sp从地址高位向下存，与$gp共用空间)
  - 封装push和pop函数

  ```
  .macro push(%n)
  addi $sp, $sp, -4
  sw %n, 0($sp)
  .end_macro
  
  .macro pop(%n)
  lw %n, 0($sp)
  addi $sp, $sp, 4
  .end_macro
  ```

- 一些指令：

  - 逻辑左移：sll 逻辑右移：srl
  - 小于置位：slt  立即数版：slti
  - 加载立即数到高16位：lui (和ori一起构造超16位的立即数)
  - 乘法：mult 除法：div(hi：余数 lo：商)

- 多重循环：每次内层循环结束时循环数需要置位

  ```
  for_i_begin:
  	for_j_begin:
  	for_j_end:
  	li j, 0
  	addi i, i, 1
  	j for_i_begin
  for_i_end:
  ```

- 储存/读取word:sw/lw   储存/读取字符:sb/lb

- .eqv  给rigister命名