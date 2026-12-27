; Library Management System - Return Book
; Student: Mufassir Hussain | Roll No: 60
; Assembler: EMU8086
; Demonstrates returning a sample book by its number.

.model small
.stack 100h
.data
    heading db 13,10,'LIBRARY MANAGEMENT SYSTEM - RETURN BOOK',13,10,'$'
    prompt db 'Enter book number to return (1-5): $'
    okmsg db 13,10,'Book returned successfully!',13,10,'$'
    badmsg db 13,10,'Invalid book number.',13,10,'$'
.code
main proc
    mov ax, @data
    mov ds, ax

    mov ah, 09h
    lea dx, heading
    int 21h
    lea dx, prompt
    int 21h

    mov ah, 01h
    int 21h

    cmp al, '1'
    jb invalid
    cmp al, '5'
    ja invalid

    lea dx, okmsg
    jmp display_msg

invalid:
    lea dx, badmsg

display_msg:
    mov ah, 09h
    int 21h
    mov ax, 4C00h
    int 21h
main endp
end main
