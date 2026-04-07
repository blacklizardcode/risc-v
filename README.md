# risc-v

## About
So I've recently started learning risc-v assembly so here is some of the stuff I made :)


### celcius to fahrenheit 

So the first script I made is a celcius to fahrenheit converter, it takes input, calculates it and then sends it to the output

<details>
<summary>how it works</summary> 
first I jump into the loop with 
`j loop_start`
, then we load the 2 constants into float registers with 

```
la t0, const1
flw ft0, 0(t0)
	
la t1, const2
flw ft1, 0(t1)
```

we read input with

```
li a7, 6
ecall
fmv.s ft2, fa0
```

by doing a system call

then we do the formula of (C * 1.8) + 32
```
fmul.s ft3, ft0, ft2
fadd.s ft4, ft3, ft1
```

after that we print the output with a systemcall:
```
fmv.s fa0, ft4
li a7, 2
ecall
```
</details>