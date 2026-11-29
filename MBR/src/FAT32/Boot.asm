%IF !FAT32.Boot.Backup
    %XDEFINE Boot() FAT32.Boot
%ELSE
    %XDEFINE Boot() FAT32.BkBoot
%ENDIF

SECTION Boot()
Boot():

jmp .code          ; BS_JmpBoot
nop                ; BS_JmpBoot
DB BS_OEMName      ; BS_OEMName
DW BPB_BytsPerSec  ; BPB_BytsPerSec
DB BPB_SecPerClus  ; BPB_SecPerClus
DW BPB_RsvdSecCnt  ; BPB_RsvdSecCnt
DB BPB_NumFATs     ; BPB_NumFATs
DW 0x0             ; BPB_RootEntCnt
DW 0x0             ; BPB_TotSec16
DB BPB_Media       ; BPB_Media
DW 0x0             ; BPB_FATSz16
DW 0x3F            ; BPB_SecPerTrk
DW 0xFF            ; BPB_NumHeads
DD 0x0             ; BPB_HiddSec
DD BPB_TotSec32    ; BPB_TotSec32
DD BPB_FATSz       ; BPB_FATSz
DW 0x0             ; BPB_ExtFlags
DW 0x0             ; BPB_FSVer
DD BPB_RootClus    ; BPB_RootClus
DW BPB_FSInfo      ; BPB_FSInfo
DW BPB_BkBootSec   ; BPB_BkBootSec
DB 12 DUP 0x0      ; BPB_Reserved
DB BS_DrvNum       ; BS_DrvNum
DB 0x0             ; BS_Reserved
DB BS_BootSig      ; BS_BootSig
DD 0x0             ; BS_VolID
DB BS_VolLab       ; BS_VolLab
DB "FAT32   "      ; BS_FilSysType

.code:
    %INCLUDE "FAT32/BootCode.asm"

DW 0xAA55          ; BS_Sign
