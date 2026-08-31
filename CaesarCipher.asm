INCLUDE Irvine32.inc

.code

; ============================================================
; CAESAR CIPHER
;
; Classic Caesar cipher implementation.
; Only alphabetic ASCII characters are shifted:
;   A-Z
;   a-z
;
; Letter case is preserved.
; Non-alphabetic characters are copied unchanged.
; The key is normalized to the range 0-25.
; ============================================================


; ============================================================
; CAESAR ENCRYPT
; ============================================================

CaesarEncrypt PROC USES esi edi ebx ecx edx,
    pDest:PTR BYTE,
    pSrc:PTR BYTE,
    key:BYTE

    mov esi, pSrc
    mov edi, pDest

    ; Normalize key to 0-25
    movzx eax, key
    xor edx, edx
    mov ecx, 26
    div ecx

    ; Remainder = normalized shift
    mov bl, dl


CE_loop:
    mov al, [esi]

    cmp al, 0
    je  CE_done


    ; --------------------------------------------------------
    ; Uppercase letters: A-Z
    ; --------------------------------------------------------

    cmp al, 'A'
    jb  CE_checkLower

    cmp al, 'Z'
    ja  CE_checkLower

    sub al, 'A'
    add al, bl

    cmp al, 26
    jb  CE_upperReady

    sub al, 26

CE_upperReady:
    add al, 'A'
    jmp CE_store


    ; --------------------------------------------------------
    ; Lowercase letters: a-z
    ; --------------------------------------------------------

CE_checkLower:
    cmp al, 'a'
    jb  CE_store

    cmp al, 'z'
    ja  CE_store

    sub al, 'a'
    add al, bl

    cmp al, 26
    jb  CE_lowerReady

    sub al, 26

CE_lowerReady:
    add al, 'a'


CE_store:
    mov [edi], al

    inc esi
    inc edi
    jmp CE_loop


CE_done:
    mov byte ptr [edi], 0
    ret

CaesarEncrypt ENDP


; ============================================================
; CAESAR DECRYPT
; ============================================================

CaesarDecrypt PROC USES esi edi ebx ecx edx,
    pDest:PTR BYTE,
    pSrc:PTR BYTE,
    key:BYTE

    mov esi, pSrc
    mov edi, pDest

    ; Normalize key to 0-25
    movzx eax, key
    xor edx, edx
    mov ecx, 26
    div ecx

    ; Remainder = normalized shift
    mov bl, dl


CD_loop:
    mov al, [esi]

    cmp al, 0
    je  CD_done


    ; --------------------------------------------------------
    ; Uppercase letters: A-Z
    ; --------------------------------------------------------

    cmp al, 'A'
    jb  CD_checkLower

    cmp al, 'Z'
    ja  CD_checkLower

    sub al, 'A'

    cmp al, bl
    jae CD_upperSubtract

    add al, 26

CD_upperSubtract:
    sub al, bl
    add al, 'A'
    jmp CD_store


    ; --------------------------------------------------------
    ; Lowercase letters: a-z
    ; --------------------------------------------------------

CD_checkLower:
    cmp al, 'a'
    jb  CD_store

    cmp al, 'z'
    ja  CD_store

    sub al, 'a'

    cmp al, bl
    jae CD_lowerSubtract

    add al, 26

CD_lowerSubtract:
    sub al, bl
    add al, 'a'


CD_store:
    mov [edi], al

    inc esi
    inc edi
    jmp CD_loop


CD_done:
    mov byte ptr [edi], 0
    ret

CaesarDecrypt ENDP

END
