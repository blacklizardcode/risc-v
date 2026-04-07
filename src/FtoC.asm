.data
# constants for stuf
const1: .float 1.8
const2: .float 32

.text
main:
j loop_start

loop_start:
	#load 1.8 into cache
	la t0, const1
	flw ft0, 0(t0)
	
	#load 32 into cache
	la t1, const2
	flw ft1, 0(t1)
	
	# read input
	li a7, 6
	ecall
	fmv.s ft2, fa0
	
	# do the formula
	fmul.s ft3, ft0, ft2
	fadd.s ft4, ft3, ft1
	
	# print output
	fmv.s fa0, ft4
	li a7, 2
	ecall
	
	# loop infinitely
	j loop_start