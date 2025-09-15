.data

greeting: .asciiz "Hello world"

.text 
main: 
	li $v0, 4
	la $a0, greeting
	syscall
	
	li $v0, 10
	syscall