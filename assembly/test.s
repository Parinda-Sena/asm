.data
array_A: .word 2,4,6,8,10,11,33,55,77,99

.text
la x18, array_A
addi x19, x0, 0 # sum = 0

addi x20, x0, 0 # i= 0
start_loop:
addi x20, x0 , 10 # 21 = 10
bge x20, x21, exit_loop # if i >= 10 go to exit_loop

#sum =+ A[i]
#temp = A[i]
slli x22, x2 ,2 
add x23, x18, x22
lw x24,0(x23) # x24 = temp A[i]
add x19, x19, x24
j start_loop
exit_loop:
add x0,x0,x0 # no op