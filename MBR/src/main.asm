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

%INCLUDE "FAT32/Reserved.asm"  ; Sector 12 - 15

%INCLUDE "FAT32/Table.asm"     ; Sector 16 - 527
%INCLUDE "FAT32/Table.asm"     ; Sector 528 - 1,039

%ASSIGN FAT32.DataUsed 0

DIR.Root.begin:
    %INCLUDE "DIR/Root.asm"               ; Sector 1,040 - 1,041
DIR.Root.end:
%ASSIGN FAT32.DataUsed FAT32.DataUsed + (DIR.Root.end - DIR.Root.begin)

DIR.Root.Bootable.begin:
    %INCLUDE "DIR/Bootable/Bootable.asm"  ; Sector 1,042 - 1,043
DIR.Root.Bootable.end:
%ASSIGN FAT32.DataUsed FAT32.DataUsed + (DIR.Root.Bootable.end - DIR.Root.Bootable.begin)

File.Bootable.Test.begin:
    INCBIN "File/Bootable/Test.txt"       ; Sector 1,044 - 1,045
File.Bootable.Test.end:
%ASSIGN ClusterSize (BPB_SecPerClus * BPB_BytsPerSec)
%ASSIGN FileSize (File.Bootable.Test.end - File.Bootable.Test.begin)
%ASSIGN PaddingSize ((ClusterSize - (FileSize % ClusterSize)) % ClusterSize)
DB PaddingSize DUP 0
%ASSIGN FAT32.DataUsed FAT32.DataUsed + FileSize + PaddingSize

DB (BPB_TotSec32 - BPB_RsvdSecCnt - BPB_FATSz * BPB_NumFATs) * 0x200 - FAT32.DataUsed DUP 0
