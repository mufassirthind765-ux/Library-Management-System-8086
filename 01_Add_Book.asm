; Library Management System - Add Book
; Student: Mufassir Hussain | Roll No: 60
; Assembler: EMU8086

.model small
.stack 100h
.data
    heading db 13,10,'LIBRARY MANAGEMENT SYSTEM - ADD BOOK',13,10,'$'
    prompt db 13,10,'Enter book title (max 30 characters): $'
    saved db 13,10,'Book title entered: $'
    newline db 13,10,'$'
    book db 31,0,31 dup('$')
.code
main proc
    mov ax, @data
    mov ds, ax

    mov ah, 09h
    lea dx, heading
    int 21h

    lea dx, prompt
    mov ah, 09h
    int 21h

    lea dx, book
    mov ah, 0Ah
    int 21h

    mov ah, 09h
    lea dx, saved
    int 21h

    mov cl, [book+1]
    mov ch, 0
    lea si, book+2
    jcxz finish

show_chars:
    mov dl, [si]
    mov ah, 02h
    int 21h
    inc si
    loop show_chars

finish:
    lea dx, newline
    mov ah, 09h
    int 21h

    mov ax, 4C00h
    int 21h
main endp
end main