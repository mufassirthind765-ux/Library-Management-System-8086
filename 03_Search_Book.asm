; Library Management System - Search Book
; Student: Mufassir Hussain | Roll No: 60
; Assembler: EMU8086
; Search is performed by selecting a book number from the sample list.

.model small
.stack 100h
.data
    heading db 13,10,'LIBRARY MANAGEMENT SYSTEM - SEARCH BOOK',13,10,'$'
    menu db 'Enter book number (1-5): $'
    found db 13,10,'Book found: $'
    notfound db 13,10,'Book not found. Choose a number from 1 to 5.',13,10,'$'
    b1 db 'Computer Fundamentals',13,10,'$'
    b2 db 'Assembly Language',13,10,'$'
    b3 db 'Database Systems',13,10,'$'
    b4 db 'Web Development',13,10,'$'
    b5 db 'Data Structures',13,10,'$'
.code
main proc
    mov ax, @data
    mov ds, ax

    mov ah, 09h
    lea dx, heading
    int 21h
    lea dx, menu
    int 21h

    mov ah, 01h
    int 21h

    cmp al, '1'
    je book1
    cmp al, '2'
    je book2
    cmp al, '3'
    je book3
    cmp al, '4'
    je book4
    cmp al, '5'
    je book5

    lea dx, notfound
    jmp print_result
book1:
    lea dx, found
    mov ah, 09h
    int 21h
    lea dx, b1
    jmp print_result
book2:
    lea dx, found
    mov ah, 09h
    int 21h
    lea dx, b2
    jmp print_result
book3:
    lea dx, found
    mov ah, 09h
    int 21h
    lea dx, b3
    jmp print_result
book4:
    lea dx, found
    mov ah, 09h
    int 21h
    lea dx, b4
    jmp print_result
book5:
    lea dx, found
    mov ah, 09h
    int 21h
    lea dx, b5

print_result:
    mov ah, 09h
    int 21h
    mov ax, 4C00h
    int 21h
main endp
end main
