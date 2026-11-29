BITS 16
ORG 0x7C00

%INCLUDE "Config/FAT32.asm"

%INCLUDE "Const/FAT32.asm"

%ASSIGN FAT32.Boot.Backup 0
%ASSIGN FAT32.FSInfo.Backup 0
%INCLUDE "FAT32/Boot.asm"      ; Sector 0
%INCLUDE "FAT32/FSInfo.asm"    ; Sector 1
DB BPB_BytsPerSec * 4 DUP 0    ; Sector 2 - 5

%ASSIGN FAT32.Boot.Backup 1
%ASSIGN FAT32.FSInfo.Backup 1
%INCLUDE "FAT32/Boot.asm"      ; Sector 6
%INCLUDE "FAT32/FSInfo.asm"    ; Sector 7
DB BPB_BytsPerSec * 4 DUP 0    ; Sector 8 - 11

%INCLUDE "FAT32/Reserved.asm"

%INCLUDE "FAT32/Table.asm"
%INCLUDE "FAT32/Table.asm"

%ASSIGN FAT32.DataUsed 0

%INCLUDE "DIR/Root.asm"

DB (BPB_TotSec32 - BPB_RsvdSecCnt - BPB_FATSz * BPB_NumFATs) * 0x200 - FAT32.DataUsed DUP 0
