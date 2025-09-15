.data
	prompt: .asciiz "Enter your name: " 
	name: .space 20
	prompt1: .asciiz "Enter your age: "
	enterGrade1: .asciiz "Enter grade1: "
	enterGrade2: .asciiz "Enter grade2: "
	enterGrade3: .asciiz "Enter grade3: "
	printAverage: .asciiz "Your average is: "
	newLine: .asciiz "\n"
.text
	main:
		#prompt for a name 
		li $v0, 4
		la $a0, prompt 
		syscall
		li $v0, 8
		la $a0, name 
		la $a1, 20
		syscall 
		
		#prompt for age 
		li $v0, 4
		la $a0, prompt1
		syscall
		li $v0, 5
		syscall
		move $s0, $v0
		
	
		#printing age 
		li $v0, 1
		move $a0, $s0
		syscall
		
		#prinitng name
		li $v0, 4
		la $a0, name
		syscall
		
		#prompt for grade1
		li $v0, 4
		la $a0, enterGrade1
		syscall
		li $v0, 5
		syscall
		move $s0, $v0
		
		#prompt for grade2
		li $v0, 4
		la $a0, enterGrade2
		syscall
		li $v0, 5
		syscall
		move $s1, $v0
		
		#prompt for grade3
		li $v0, 4
		la $a0, enterGrade3
		syscall
		li $v0, 5
		syscall
		move $s2, $v0
		
		#print the grades
		li $v0, 1
		move $a0, $s0
		syscall
		jal printNewLine
		
		li $v0, 1
		move $a0, $s1
		syscall
		jal printNewLine
		
		li $v0, 1
		move $a0, $s2
		syscall
		jal printNewLine
		
		#im can simplfiy most of this with functions
		
		#computing the average
		add $t1, $s0, $s1
		add $t1, $t1, $s2
		
		addi $t3, $zero, 3
		div $t2, $t1, 3
		
		jal printNewLine
		
		li $v0, 4
		la $a0, printAverage
		syscall
		li $v0, 1
		move $a0, $t2
		syscall 
		
		
		
		jal exit
		
		
		
.text 
	printNewLine:
		li $v0, 4
		la $a0, newLine
		syscall
		
		jr $ra		
		
	exit:
		li $v0, 10
		syscall
		
		jr $ra
		
		
		
		
		
		
		
		
		
		
		
		
		
		
