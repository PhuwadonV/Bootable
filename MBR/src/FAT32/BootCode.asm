%IF !FAT32.Boot.Backup
    %XDEFINE Boot() FAT32.Boot
%ELSE
    %XDEFINE Boot() FAT32.BkBoot
%ENDIF

cli
xor ax, ax
mov ss, ax
mov sp, 0x7C00
mov es, ax
mov ds, ax
cld
mov si, sp
mov di, 0x600
mov cx, 0x200
rep movsb
jmp 0:.main

Boot().main.offset EQU ($ - $$)

SECTION Boot().main ALIGN=1 VSTART=(0x600 + Boot().main.offset)
.main:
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
.loop:
    jmp .loop

DB 0x1FE - Boot().main.offset - ($ - $$) DUP 0
