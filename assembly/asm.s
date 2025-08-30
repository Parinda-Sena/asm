addi x18,x0,10 # n = 10
addi x19,x0,0 # n = 20

# for (i=0; i<n,i++)
addi x20,x0,0 # i=0
start_loop :
bge x20, x18, exit_loop # if i >= n go to  exit_loop


# sum += i+1 # sum= sum + i + 1
addi x21,x20,1 #temp = i + 1
add x19, x19, x21 # sum = sum + temp
addi x20, x20, 1 # i++ 
j start_loop

exit_loop :
addi x18 , x18 , 1 # n++
