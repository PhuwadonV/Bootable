SECTION FAT32.Reserved
FAT32.Reserved:

.print:
    mov bx, 0x7
    mov ah, 0xE
    mov al, "T"
    int 0x10
    mov al, "e"
    int 0x10
    mov al, "s"
    int 0x10
    mov al, "t"
    int 0x10
.halt:
    cli
    hlt
    jmp .halt

DB BPB_RsvdSecCnt * 0x200 - 0x1800 - ($ - $$) DUP 0
