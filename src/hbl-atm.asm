bits 16
org 100h

jmp start

; --- Data ---
pin         db '1234'
inp         times 4 db 0
bal         dw 10000
count       db 4
temp_val    dw 0
choice      db 0        ; <-- choice yahan store hogi

login_t     db '+===========================================+',13,10
            db '|           HBL ATM - PIN REQUIRED          |',13,10
            db '+===========================================+',13,10,'$'
m2_pin      db ' >> Enter Your 4-Digit PIN: $'
m3_wrong    db 13,10,' [!] WRONG PIN! ACCESS DENIED.',13,10,'$'
m4_success  db 13,10,' [OK] LOGIN SUCCESSFUL!',13,10,'$'

menu_t1     db 13,10,'+===========================================+',13,10
            db '|            HBL ATM - MAIN MENU            |',13,10
            db '+===========================================+',13,10,'$'
menu_ops    db '|  [1] Check Balance                        |',13,10
            db '|  [2] Deposit Cash                         |',13,10
            db '|  [3] Withdraw Cash                        |',13,10
            db '|  [4] Logout & Exit                        |',13,10
            db '+===========================================+',13,10,'$'
m9_choice   db ' >> Enter Choice (1-4): $'

m10_bal     db 13,10,' [+] Current Balance: Rs. $'
m11_dep     db 13,10,' [>] Enter Deposit Amount: Rs. $'
m11_ok      db 13,10,' [OK] Amount Deposited Successfully!',13,10,'$'
m12_with    db 13,10,' [>] Enter Withdraw Amount: Rs. $'
m12_ok      db 13,10,' [OK] Cash Dispensed! Please Collect Cash.',13,10,'$'
m13_low     db 13,10,' [!] ERROR: Insufficient Balance!',13,10,'$'

exit_box    db 13,10,'+-------------------------------------------+',13,10
            db '|  SESSION ENDED                            |',13,10
            db '|  Thank you for using HBL ATM!             |',13,10
            db '|  Have a great day!                        |',13,10
            db '+-------------------------------------------+',13,10,'$'

; ===== START =====
start:
    mov ah, 06h
    xor al, al
    xor cx, cx
    mov dx, 184Fh
    mov bh, 07h
    int 10h

    mov ah, 02h
    mov bh, 0
    mov dx, 0
    int 10h

    ; Login box - Cyan
    mov bl, 0Bh
    mov dx, login_t
    call print_color

    ; PIN prompt - Yellow
    mov bl, 0Eh
    mov dx, m2_pin
    call print_color

; ===== PIN INPUT =====
    mov si, inp
    mov byte [count], 4

readp:
    mov ah, 08h
    int 21h
    mov [si], al
    inc si

    ; Print * for each digit
    pusha
    mov ah, 09h
    mov al, '*'
    mov bh, 0
    mov bl, 0Fh
    mov cx, 1
    int 10h
    mov ah, 03h
    mov bh, 0
    int 10h
    inc dl
    mov ah, 02h
    mov bh, 0
    int 10h
    popa

    dec byte [count]
    jnz readp

; ===== PIN CHECK =====
    mov si, pin
    mov di, inp
    mov cx, 4

checkp:
    mov al, [si]
    mov ah, [di]        ; AH use karo BL bachane ke liye
    cmp al, ah
    jne wrong
    inc si
    inc di
    loop checkp

    mov bl, 0Ah
    mov dx, m4_success
    call print_color
    jmp menu

wrong:
    mov bl, 0Ch
    mov dx, m3_wrong
    call print_color
    mov ah, 4Ch
    int 21h

; ===== MENU =====
menu:
    mov bl, 0Bh
    mov dx, menu_t1
    call print_color

    mov bl, 0Fh
    mov dx, menu_ops
    call print_color

    mov bl, 0Eh
    mov dx, m9_choice
    call print_color

    ; Input lو aur memory mein save karo
    mov ah, 0Ch
    mov al, 01h
    int 21h
    mov [choice], al    ; <-- register mein nahi, memory mein save

    mov al, [choice]
    cmp al, '1'
    je balance
    cmp al, '2'
    je deposit
    cmp al, '3'
    je withdraw
    cmp al, '4'
    je exit
    jmp menu

; ===== BALANCE =====
balance:
    mov bl, 0Ah
    mov dx, m10_bal
    call print_color

    mov ax, [bal]
    call printnum       ; Simple printnum - no color register needed

    ; Newline
    mov ah, 02h
    mov dl, 13
    int 21h
    mov ah, 02h
    mov dl, 10
    int 21h

    jmp menu

; ===== DEPOSIT =====
deposit:
    mov bl, 0Fh
    mov dx, m11_dep
    call print_color

    call readnum
    add [bal], ax

    mov bl, 0Ah
    mov dx, m11_ok
    call print_color
    jmp menu

; ===== WITHDRAW =====
withdraw:
    mov bl, 0Fh
    mov dx, m12_with
    call print_color

    call readnum
    mov [temp_val], ax

    mov ax, [bal]
    cmp ax, [temp_val]
    jb low_balance

    mov ax, [temp_val]
    sub [bal], ax

    mov bl, 0Ah
    mov dx, m12_ok
    call print_color
    jmp menu

low_balance:
    mov bl, 0Ch
    mov dx, m13_low
    call print_color
    jmp menu

; ===== EXIT =====
exit:
    mov bl, 0Dh
    mov dx, exit_box
    call print_color
    mov ah, 4Ch
    int 21h

; ***************************************************************
; PRINT COLOR  -  BL=color, DX=string
; ***************************************************************
print_color:
    pusha
    mov si, dx          ; SI = string pointer

.loop:
    mov al, [si]
    cmp al, '$'
    je .done
    cmp al, 13
    je .ctrl
    cmp al, 10
    je .ctrl

    mov ah, 09h
    mov bh, 0
    mov cx, 1
    int 10h             ; print with color in BL

    ; advance cursor
    mov ah, 03h
    mov bh, 0
    int 10h
    inc dl
    mov ah, 02h
    mov bh, 0
    int 10h

    inc si
    jmp .loop

.ctrl:
    mov ah, 02h
    mov dl, al
    int 21h
    inc si
    jmp .loop

.done:
    popa
    ret

; ***************************************************************
; READ NUMBER  -  returns AX = number
; ***************************************************************
readnum:
    push bx
    push cx

    xor bx, bx          ; BX = accumulator

.r1:
    mov ah, 1
    int 21h
    cmp al, 13
    je .rdone

    sub al, '0'
    xor ah, ah          ; AX = digit (no DX corruption)
    push ax

    mov ax, bx
    mov cx, 10
    mul cx              ; AX = BX*10  -- CX use, DX safe
    
    pop cx
    add ax, cx
    mov bx, ax
    jmp .r1

.rdone:
    mov ax, bx
    pop cx
    pop bx
    ret

; ***************************************************************
; PRINT NUMBER  -  AX = number to print
; Uses INT 21h AH=02h only - 100% reliable
; ***************************************************************
printnum:
    push ax
    push bx
    push cx
    push dx

    mov bx, 10
    xor cx, cx

.p1:
    xor dx, dx
    div bx              ; AX=quotient, DX=remainder
    push dx
    inc cx
    cmp ax, 0
    jne .p1

.p2:
    pop dx
    add dl, '0'
    mov ah, 02h
    int 21h             ; print DL
    loop .p2

    pop dx
    pop cx
    pop bx
    pop ax
    ret
