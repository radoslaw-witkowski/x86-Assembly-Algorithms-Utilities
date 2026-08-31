INCLUDE Irvine32.inc

.code

RemoveSpaces PROC USES esi edi,
    pDest:PTR BYTE,
    pSrc:PTR BYTE

    mov esi, pSrc
    mov edi, pDest

RS_loop:
    mov al, [esi]
    cmp al, 0
    je  RS_doneTerm

    cmp al, ' '
    je  RS_skipCopy

    mov [edi], al
    inc edi

RS_skipCopy:
    inc esi
    jmp RS_loop

RS_doneTerm:
    mov byte ptr [edi], 0
    ret
RemoveSpaces ENDP

ToUpper PROC USES esi edi,
    pDest:PTR BYTE,
    pSrc:PTR BYTE

    mov esi, pSrc
    mov edi, pDest

TU_loop:
    mov al, [esi]
    cmp al, 0
    je  TU_doneTerm

    cmp al, 'a'
    jb  TU_notLower
    cmp al, 'z'
    ja  TU_notLower
    sub al, 32

TU_notLower:
    mov [edi], al
    inc esi
    inc edi
    jmp TU_loop

TU_doneTerm:
    mov byte ptr [edi], 0
    ret
ToUpper ENDP

ToLower PROC USES esi edi,
    pDest:PTR BYTE,
    pSrc:PTR BYTE

    mov esi, pSrc
    mov edi, pDest

TL_loop:
    mov al, [esi]
    cmp al, 0
    je  TL_doneTerm

    cmp al, 'A'
    jb  TL_notUpper
    cmp al, 'Z'
    ja  TL_notUpper
    add al, 32

TL_notUpper:
    mov [edi], al
    inc esi
    inc edi
    jmp TL_loop

TL_doneTerm:
    mov byte ptr [edi], 0
    ret
ToLower ENDP

CapitalizeWords PROC USES esi edi ebx,
    pDest:PTR BYTE,
    pSrc:PTR BYTE

    mov esi, pSrc
    mov edi, pDest
    mov bl, 1

CW_loop:
    mov al, [esi]
    cmp al, 0
    je  CW_doneTerm

    cmp al, ' '
    je  CW_space

    cmp bl, 1
    jne CW_middle

    cmp al, 'a'
    jb  CW_afterBegin
    cmp al, 'z'
    ja  CW_afterBegin
    sub al, 32

CW_afterBegin:
    mov bl, 0
    jmp CW_store

CW_middle:
    cmp al, 'A'
    jb  CW_store
    cmp al, 'Z'
    ja  CW_store
    add al, 32

CW_store:
    mov [edi], al
    inc esi
    inc edi
    jmp CW_loop

CW_space:
    mov bl, 1
    mov [edi], al
    inc esi
    inc edi
    jmp CW_loop

CW_doneTerm:
    mov byte ptr [edi], 0
    ret
CapitalizeWords ENDP

END
