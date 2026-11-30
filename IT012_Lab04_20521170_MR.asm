# Ho ten: Nguyen Quoc Dat | MSSV: 20521170 | Muc dich: Tinh dien nang 12 thang va dem so thang theo tung bac gia (1..4)
# Thanh ghi: $s0 = reading, $s1 = usage, $s2 = cnt, $s3 = bien dem i/k, $s4 = gioi han vong lap, $t2 = dien nang thang

.data
m1:      .asciiz "Thang "
m2:      .asciiz ": "
mb:      .asciiz "Bac "
nl:      .asciiz "\n"
reading: .word 1000, 1095, 1205, 1345, 1510, 1715, 1955
         .word 2210, 2440, 2625, 2775, 2895, 2995
usage:   .space 48
cnt:     .word 0, 0, 0, 0

.text
.globl main
main:
  la   $s0, reading     # $s0 = dia chi nen reading
  la   $s1, usage       # $s1 = dia chi nen usage
  addi $s3, $zero, 0    # i = 0
  addi $s4, $zero, 12   # n = 12

# Vong lap 1: Tinh dien nang 12 thang va luu vao mang usage
LoopCalc:
  beq  $s3, $s4, StartCount
  sll  $t0, $s3, 2      # $t0 = 4 * i
  add  $t1, $s0, $t0    # $t1 = dia chi reading[i]
  lw   $t2, 0($t1)      # $t2 = reading[i]
  lw   $t3, 4($t1)      # $t3 = reading[i+1]
  sub  $t4, $t3, $t2    # $t4 = usage[i]
  add  $t5, $s1, $t0    # $t5 = dia chi usage[i]
  sw   $t4, 0($t5)      # luu vao usage[i]
  addi $s3, $s3, 1      # i = i + 1
  j    LoopCalc

# Vong lap 2: Duyet mang usage va tang bien dem bac gia tuong ung trong cnt
StartCount:
  la   $s2, cnt         # $s2 = dia chi nen cnt
  addi $s3, $zero, 0    # i = 0

LoopCount:
  beq  $s3, $s4, StartPrint
  sll  $t0, $s3, 2      # $t0 = 4 * i
  add  $t1, $s1, $t0    # $t1 = dia chi usage[i]
  lw   $t2, 0($t1)      # $t2 = usage[i]

  # Xac dinh chi so bac (0..3) dat vao $t3
  slti $t4, $t2, 101
  bne  $t4, $zero, SetB1

  slti $t4, $t2, 151
  bne  $t4, $zero, SetB2

  slti $t4, $t2, 201
  bne  $t4, $zero, SetB3

  addi $t3, $zero, 3    # Bac 4 -> chi so 3
  j    IncCnt

SetB1:
  addi $t3, $zero, 0    # Bac 1 -> chi so 0
  j    IncCnt

SetB2:
  addi $t3, $zero, 1    # Bac 2 -> chi so 1
  j    IncCnt

SetB3:
  addi $t3, $zero, 2    # Bac 3 -> chi so 2

IncCnt:
  sll  $t4, $t3, 2      # $t4 = 4 * chi_so_bac
  add  $t5, $s2, $t4    # $t5 = dia chi cnt[chi_so_bac]
  lw   $t6, 0($t5)      # doc gia tri hien tai
  addi $t6, $t6, 1      # tang them 1
  sw   $t6, 0($t5)      # ghi lai vao bo nho

  addi $s3, $s3, 1      # i = i + 1
  j    LoopCount

# Vong lap 3: In ket qua 4 bac
StartPrint:
  addi $s3, $zero, 0    # k = 0..3
  addi $s4, $zero, 4

LoopPrint:
  beq  $s3, $s4, Done
  li   $v0, 4
  la   $a0, mb
  syscall

  li   $v0, 1
  addi $a0, $s3, 1      # in so bac (1..4)
  syscall

  li   $v0, 4
  la   $a0, m2
  syscall

  sll  $t0, $s3, 2      # $t0 = 4 * k
  add  $t1, $s2, $t0    # $t1 = dia chi cnt[k]
  lw   $a0, 0($t1)      # nap cnt[k]
  li   $v0, 1
  syscall

  li   $v0, 4
  la   $a0, nl
  syscall

  addi $s3, $s3, 1      # k = k + 1
  j    LoopPrint

Done:
  li   $v0, 10
  syscall