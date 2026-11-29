%IF !FAT32.FSInfo.Backup
    DB "RRaA"          ; FSI_LeadSig
    DB 480 DUP 0       ; FSI_Reserved1
    DB "rrAa"          ; FSI_StrucSig
    DD FSI_Free_Count  ; FSI_Free_Count
    DD FSI_Nxt_Free    ; FSI_Nxt_Free
    DB 12 DUP 0        ; FSI_Reserved2
    DD 0xAA550000      ; FSI_TrailSig
%ELSE
    DB "RRaA"          ; FSI_LeadSig
    DB 480 DUP 0       ; FSI_Reserved1
    DB "rrAa"          ; FSI_StrucSig
    DD 0xFFFFFFFF      ; FSI_Free_Count
    DD 0x2             ; FSI_Nxt_Free
    DB 12 DUP 0        ; FSI_Reserved2
    DD 0xAA550000      ; FSI_TrailSig
%ENDIF
