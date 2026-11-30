# Ho ten: Nguyen Quoc Dat | MSSV: 20521170 | Muc dich: Nhap dien nang tieu thu (kWh) va xac dinh bac gia dien (1..4)
# Thanh ghi: $s0 = dien nang nhap vao (kWh), $s1 = bac gia dien (1..4), $t0 = bien tam so sanh

.data
prompt: .asciiz "Nhap dien nang (kWh): "
msg:    .asciiz "Bac: "
nl:     .asciiz "\n"

.text
.globl main
main:
  li  $v0, 4
  la  $a0, prompt
  syscall

  li  $v0, 5            # doc kWh, ket qua o $v0
  syscall
  add $s0, $v0, $zero   # $s0 = dien nang (kWh)

  # Kiem tra Bac 1: <= 100 (tuong duong < 101)
  slti $t0, $s0, 101
  bne  $t0, $zero, Bac1

  # Kiem tra Bac 2: 101..150 (tuong duong < 151)
  slti $t0, $s0, 151
  bne  $t0, $zero, Bac2

  # Kiem tra Bac 3: 151..200 (tuong duong < 201)
  slti $t0, $s0, 201
  bne  $t0, $zero, Bac3

  # Con lai la Bac 4: >= 201
  addi $s1, $zero, 4
  j    InKetQua

Bac1:
  addi $s1, $zero, 1
  j    InKetQua

Bac2:
  addi $s1, $zero, 2
  j    InKetQua

Bac3:
  addi $s1, $zero, 3

InKetQua:
  li  $v0, 4
  la  $a0, msg
  syscall

  li  $v0, 1
  add $a0, $s1, $zero
  syscall

  li  $v0, 4
  la  $a0, nl
  syscall

  li  $v0, 10
  syscall