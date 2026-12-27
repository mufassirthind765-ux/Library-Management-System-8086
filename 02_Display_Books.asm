; Library Management System - Display Books
; Student: Mufassir Hussain | Roll No: 60
; Assembler: EMU8086

.model small
.stack 100h
.data
    heading db 13,10,'LIBRARY MANAGEMENT SYSTEM - BOOK LIST',13,10,'$'
    line1 db '1. Computer Fundamentals',13,10,'$'
    line2 db '2. Assembly Language',13,10,'$'
    line3 db '3. Database Systems',13,10,'$'
    line4 db '4. Web Development',13,10,'$'
    line5 db '5. Data Structures',13,10,'$'
.code
main proc
    mov ax, @data
    mov ds, ax

    mov ah, 09h
    lea dx, heading
    int 21h
    lea dx, line1
    int 21h
    lea dx, line2
    int 21h
    lea dx, line3
    int 21h
    lea dx, line4
    int 21h
    lea dx, line5
    int 21h

    mov ax, 4C00h
    int 21h
main endp
end main
