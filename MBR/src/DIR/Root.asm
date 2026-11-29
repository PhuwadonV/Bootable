DIR.Root.begin:

DB VolumeLabel     ; DIR_Name
DB ATTR_VOLUME_ID  ; DIR_Attr
DB 0x0             ; DIR_NTRes
DB 0x0             ; DIR_CrtTimeTenth
DW 0x0             ; DIR_CrtTime
DW 0x0             ; DIR_CrtDate
DW 0x0             ; DIR_LstAccDate
DW 0x0             ; DIR_FstClusHI
DW 0x0             ; DIR_WrtTime
DW 0x0             ; DIR_WrtDate
DW 0x0             ; DIR_FstClusLO
DD 0x0             ; DIR_FileSize

DIR.Root.end:

%ASSIGN FAT32.DataUsed FAT32.DataUsed + (DIR.Root.end - DIR.Root.begin)
