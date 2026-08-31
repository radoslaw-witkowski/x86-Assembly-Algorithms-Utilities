INCLUDE Irvine32.inc

.code

; ============================================================
; BYTE SHIFT CIPHER
; Shifts every byte by the specified key value.
; ============================================================

ByteShiftEncrypt PROC USES esi edi ebx,
    pDest:PTR BYTE,
    pSrc:PTR BYTE,
    key:BYTE

    mov esi, pSrc
    mov edi, pDest
    movzx ebx, key

BSE_loop:
    mov al, [esi]
    cmp al, 0
    je  BSE_done

    add al, bl
    mov [edi], al

    inc esi
    inc edi
    jmp BSE_loop

BSE_done:
    mov byte ptr [edi], 0
    ret

ByteShiftEncrypt ENDP


ByteShiftDecrypt PROC USES esi edi ebx,
    pDest:PTR BYTE,
    pSrc:PTR BYTE,
    key:BYTE

    mov esi, pSrc
    mov edi, pDest
    movzx ebx, key

BSD_loop:
    mov al, [esi]
    cmp al, 0
    je  BSD_done

    sub al, bl
    mov [edi], al

    inc esi
    inc edi
    jmp BSD_loop

BSD_done:
    mov byte ptr [edi], 0
    ret

ByteShiftDecrypt ENDP


; ============================================================
; REPEATING-KEY XOR CIPHER
; Applies XOR using a repeating byte key.
; ============================================================

XorEncrypt PROC USES esi edi ebp ebx ecx edx,
    pDest:PTR BYTE,
    pSrc:PTR BYTE,
    pKey:PTR BYTE,
    keyLen:DWORD

    mov esi, pSrc
    mov edi, pDest
    mov ebp, pKey
    mov ecx, keyLen
    xor edx, edx

XE_loop:
    mov al, [esi]
    cmp al, 0
    je  XE_done

    test ecx, ecx
    jz   XE_noXor

    mov bl, [ebp + edx]
    xor al, bl

    inc edx
    cmp edx, ecx
    jb  XE_store

    xor edx, edx

XE_store:
XE_noXor:
    mov [edi], al

    inc esi
    inc edi
    jmp XE_loop

XE_done:
    mov byte ptr [edi], 0
    ret

XorEncrypt ENDP


XorDecrypt PROC USES esi edi ebp ebx ecx edx,
    pDest:PTR BYTE,
    pSrc:PTR BYTE,
    pKey:PTR BYTE,
    keyLen:DWORD

    mov esi, pSrc
    mov edi, pDest
    mov ebp, pKey
    mov ecx, keyLen
    xor edx, edx

XD_loop:
    mov al, [esi]
    cmp al, 0
    je  XD_done

    test ecx, ecx
    jz   XD_noXor

    mov bl, [ebp + edx]
    xor al, bl

    inc edx
    cmp edx, ecx
    jb  XD_store

    xor edx, edx

XD_store:
XD_noXor:
    mov [edi], al

    inc esi
    inc edi
    jmp XD_loop

XD_done:
    mov byte ptr [edi], 0
    ret

XorDecrypt ENDP

END