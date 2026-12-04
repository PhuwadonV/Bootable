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
nop
nop

Boot().main.offset EQU ($ - $$)

SECTION Boot().main ALIGN=1 VSTART=(0x600 + Boot().main.offset)
.main:
    mov ah, 0x42
    mov si, .diskAddressPacket
    int 0x13
    jc .printError
    jmp 0x7C00
.printError:
    mov bx, 0x7
    mov ah, 0xE
    mov si, .errorMessage
.printErrorChar:
    lodsb
    test al, al
    jz .halt
    int 0x10
    jmp .printErrorChar
.halt:
    cli
    hlt
    jmp .halt
ALIGN 4
.diskAddressPacket:
    DB 0x10
    DB 0x0
    DW 0x4
    DW 0x7C00
    DW 0x0
    DQ 0xC
.errorMessage:
    DB "Boot Failed", 0

DB 0x1FE - Boot().main.offset - ($ - $$) DUP 0
