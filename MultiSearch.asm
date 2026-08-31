INCLUDE Irvine32.inc

.code

; ============================================================
; LINEAR SEARCH
; ============================================================

LinearSearch PROC USES esi ebx ecx,
    value:DWORD,
    pArray:PTR DWORD,
    count:DWORD

    mov esi, pArray
    mov ebx, value
    mov ecx, count
    xor eax, eax

    cmp ecx, 0
    je  LS_notFound

LS_loop:
    cmp [esi], ebx
    je  LS_found

    add esi, 4
    inc eax
    loop LS_loop

LS_notFound:
    mov eax, 0FFFFh
    ret

LS_found:
    ret

LinearSearch ENDP


; ============================================================
; LINEAR SEARCH WITH SENTINEL
; ============================================================

LinearSearch_Sentinel PROC USES esi ebx ecx edx edi,
    value:DWORD,
    pArray:PTR DWORD,
    count:DWORD

    mov ebx, value
    mov esi, pArray
    mov ecx, count

    cmp ecx, 0
    je  LSS_notFound

    ; Address of the last array element
    mov edi, ecx
    dec edi
    imul edi, 4
    add edi, esi

    ; Save the original last element
    mov edx, [edi]

    ; Install sentinel
    mov [edi], ebx

    xor eax, eax

LSS_loop:
    cmp [esi], ebx
    je  LSS_foundOrGuard

    add esi, 4
    inc eax
    jmp LSS_loop

LSS_foundOrGuard:
    ; Restore the original last element
    mov [edi], edx

    ; Last valid index = count - 1
    mov ecx, count
    dec ecx

    ; If match occurred before the sentinel position,
    ; it is definitely a real match
    cmp eax, ecx
    jb  LSS_realFound

    ; Otherwise the match occurred at the last position.
    ; Check whether the original last element really matched.
    cmp edx, ebx
    je  LSS_realFound

LSS_notFound:
    mov eax, 0FFFFh
    ret

LSS_realFound:
    ret

LinearSearch_Sentinel ENDP


; ============================================================
; BINARY SEARCH
; Array must be sorted in ascending order
; ============================================================

BinarySearch PROC USES esi ebx ecx edx edi ebp,
    value:DWORD,
    pArray:PTR DWORD,
    count:DWORD

    mov ebx, value
    mov esi, pArray
    mov ecx, count

    cmp ecx, 0
    je  BS_notFound

    ; Left index
    xor eax, eax

    ; Right index = count - 1
    mov edx, ecx
    dec edx

BS_loop:
    cmp eax, edx
    jg  BS_notFound

    ; middle = (left + right) / 2
    mov edi, eax
    add edi, edx
    shr edi, 1

    mov ebp, [esi + edi*4]

    cmp ebp, ebx
    je  BS_found

    jl  BS_goRight

    ; Search left half
    mov edx, edi
    dec edx
    jmp BS_loop

BS_goRight:
    ; Search right half
    mov eax, edi
    inc eax
    jmp BS_loop

BS_found:
    mov eax, edi
    ret

BS_notFound:
    mov eax, 0FFFFh
    ret

BinarySearch ENDP

END