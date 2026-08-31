INCLUDE Irvine32.inc


; ============================================================
; EXTERNAL PROCEDURES
; ============================================================

; CaesarCipher.asm
EXTERN CaesarEncrypt :PROC
EXTERN CaesarDecrypt :PROC

; CryptoLib.asm
EXTERN ByteShiftEncrypt :PROC
EXTERN ByteShiftDecrypt :PROC
EXTERN XorEncrypt       :PROC
EXTERN XorDecrypt       :PROC

; TextFormatter.asm
EXTERN RemoveSpaces    :PROC
EXTERN ToUpper         :PROC
EXTERN ToLower         :PROC
EXTERN CapitalizeWords :PROC

; MultiSearch.asm
EXTERN LinearSearch          :PROC
EXTERN LinearSearch_Sentinel :PROC
EXTERN BinarySearch          :PROC


.data

; ============================================================
; HEADERS
; ============================================================

titleMain BYTE "x86 Assembly Algorithms and Utilities",0

headerCaesar BYTE "=== Caesar Cipher ===",0
headerByteShift BYTE "=== Byte Shift Cipher ===",0
headerXor BYTE "=== Repeating-Key XOR ===",0
headerText BYTE "=== Text Formatting ===",0
headerSearch BYTE "=== Search Algorithms ===",0


; ============================================================
; CRYPTO TEST DATA
; ============================================================

cryptoText BYTE "Ala ma kota!",0

caesarEncrypted BYTE 100 DUP(?)
caesarDecrypted BYTE 100 DUP(?)

byteShiftEncrypted BYTE 100 DUP(?)
byteShiftDecrypted BYTE 100 DUP(?)

xorEncrypted BYTE 100 DUP(?)
xorDecrypted BYTE 100 DUP(?)

caesarKey BYTE 3
byteShiftKey BYTE 3

xorKey BYTE 5,7,9
xorKeyLength DWORD 3


; Labels

labelOriginal BYTE "Original:        ",0
labelEncrypted BYTE "Encrypted:       ",0
labelDecrypted BYTE "Decrypted:       ",0


; ============================================================
; TEXT FORMATTER TEST DATA
; ============================================================

textInput BYTE "ala  MA    KOTA",0

removeSpacesBuffer BYTE 100 DUP(?)
upperBuffer BYTE 100 DUP(?)
lowerBuffer BYTE 100 DUP(?)
capitalizeBuffer BYTE 100 DUP(?)

labelTextOriginal BYTE "Original:        ",0
labelNoSpaces BYTE "RemoveSpaces:    ",0
labelUpper BYTE "ToUpper:         ",0
labelLower BYTE "ToLower:         ",0
labelCapitalize BYTE "CapitalizeWords: ",0


; ============================================================
; SEARCH TEST DATA
; ============================================================

numbers DWORD 1,3,5,7,9,11,13
numbersCount DWORD 7

labelLinear BYTE "LinearSearch (7):          ",0
labelSentinelFound BYTE "SentinelSearch (9):        ",0
labelSentinelLast BYTE "SentinelSearch (13):       ",0
labelSentinelMissing BYTE "SentinelSearch (8):        ",0
labelBinary BYTE "BinarySearch (11):         ",0
labelBinaryMissing BYTE "BinarySearch (12):         ",0

labelNotFound BYTE "not found",0


.code


; ============================================================
; PRINT SEARCH RESULT
;
; Input:
;   EAX = returned index
;
; 0FFFFh means "not found".
; ============================================================

PrintSearchResult PROC

    cmp eax, 0FFFFh
    je  PSR_notFound

    call WriteDec
    call Crlf
    ret

PSR_notFound:
    mov edx, OFFSET labelNotFound
    call WriteString
    call Crlf
    ret

PrintSearchResult ENDP


; ============================================================
; MAIN
; ============================================================

main PROC

    call Clrscr

    mov edx, OFFSET titleMain
    call WriteString
    call Crlf
    call Crlf


; ============================================================
; CAESAR CIPHER
; ============================================================

    mov edx, OFFSET headerCaesar
    call WriteString
    call Crlf

    mov edx, OFFSET labelOriginal
    call WriteString

    mov edx, OFFSET cryptoText
    call WriteString
    call Crlf


    ; Encrypt

    push caesarKey
    push OFFSET cryptoText
    push OFFSET caesarEncrypted
    call CaesarEncrypt


    mov edx, OFFSET labelEncrypted
    call WriteString

    mov edx, OFFSET caesarEncrypted
    call WriteString
    call Crlf


    ; Decrypt

    push caesarKey
    push OFFSET caesarEncrypted
    push OFFSET caesarDecrypted
    call CaesarDecrypt


    mov edx, OFFSET labelDecrypted
    call WriteString

    mov edx, OFFSET caesarDecrypted
    call WriteString
    call Crlf
    call Crlf


; ============================================================
; BYTE SHIFT CIPHER
; ============================================================

    mov edx, OFFSET headerByteShift
    call WriteString
    call Crlf

    mov edx, OFFSET labelOriginal
    call WriteString

    mov edx, OFFSET cryptoText
    call WriteString
    call Crlf


    ; Encrypt

    push byteShiftKey
    push OFFSET cryptoText
    push OFFSET byteShiftEncrypted
    call ByteShiftEncrypt


    mov edx, OFFSET labelEncrypted
    call WriteString

    mov edx, OFFSET byteShiftEncrypted
    call WriteString
    call Crlf


    ; Decrypt

    push byteShiftKey
    push OFFSET byteShiftEncrypted
    push OFFSET byteShiftDecrypted
    call ByteShiftDecrypt


    mov edx, OFFSET labelDecrypted
    call WriteString

    mov edx, OFFSET byteShiftDecrypted
    call WriteString
    call Crlf
    call Crlf


; ============================================================
; REPEATING-KEY XOR
; ============================================================

    mov edx, OFFSET headerXor
    call WriteString
    call Crlf

    mov edx, OFFSET labelOriginal
    call WriteString

    mov edx, OFFSET cryptoText
    call WriteString
    call Crlf


    ; Encrypt

    push xorKeyLength
    push OFFSET xorKey
    push OFFSET cryptoText
    push OFFSET xorEncrypted
    call XorEncrypt


    ; XOR ciphertext may contain non-printable characters,
    ; so the encrypted buffer is not printed directly.


    ; Decrypt

    push xorKeyLength
    push OFFSET xorKey
    push OFFSET xorEncrypted
    push OFFSET xorDecrypted
    call XorDecrypt


    mov edx, OFFSET labelDecrypted
    call WriteString

    mov edx, OFFSET xorDecrypted
    call WriteString
    call Crlf
    call Crlf


; ============================================================
; TEXT FORMATTING
; ============================================================

    mov edx, OFFSET headerText
    call WriteString
    call Crlf


    mov edx, OFFSET labelTextOriginal
    call WriteString

    mov edx, OFFSET textInput
    call WriteString
    call Crlf


    ; Remove spaces

    push OFFSET textInput
    push OFFSET removeSpacesBuffer
    call RemoveSpaces

    mov edx, OFFSET labelNoSpaces
    call WriteString

    mov edx, OFFSET removeSpacesBuffer
    call WriteString
    call Crlf


    ; Uppercase

    push OFFSET textInput
    push OFFSET upperBuffer
    call ToUpper

    mov edx, OFFSET labelUpper
    call WriteString

    mov edx, OFFSET upperBuffer
    call WriteString
    call Crlf


    ; Lowercase

    push OFFSET textInput
    push OFFSET lowerBuffer
    call ToLower

    mov edx, OFFSET labelLower
    call WriteString

    mov edx, OFFSET lowerBuffer
    call WriteString
    call Crlf


    ; Capitalize words

    push OFFSET textInput
    push OFFSET capitalizeBuffer
    call CapitalizeWords

    mov edx, OFFSET labelCapitalize
    call WriteString

    mov edx, OFFSET capitalizeBuffer
    call WriteString
    call Crlf
    call Crlf


; ============================================================
; SEARCH ALGORITHMS
; ============================================================

    mov edx, OFFSET headerSearch
    call WriteString
    call Crlf


    ; --------------------------------------------------------
    ; Linear Search
    ; Search for 7 -> expected index 3
    ; --------------------------------------------------------

    mov edx, OFFSET labelLinear
    call WriteString

    push numbersCount
    push OFFSET numbers
    push 7
    call LinearSearch

    call PrintSearchResult


    ; --------------------------------------------------------
    ; Sentinel Search
    ; Search for 9 -> expected index 4
    ; --------------------------------------------------------

    mov edx, OFFSET labelSentinelFound
    call WriteString

    push numbersCount
    push OFFSET numbers
    push 9
    call LinearSearch_Sentinel

    call PrintSearchResult


    ; --------------------------------------------------------
    ; Sentinel Search
    ; Search for last element 13 -> expected index 6
    ;
    ; Important test for the sentinel implementation.
    ; --------------------------------------------------------

    mov edx, OFFSET labelSentinelLast
    call WriteString

    push numbersCount
    push OFFSET numbers
    push 13
    call LinearSearch_Sentinel

    call PrintSearchResult


    ; --------------------------------------------------------
    ; Sentinel Search
    ; Search for missing value 8 -> expected "not found"
    ;
    ; This verifies that the temporary sentinel is not
    ; incorrectly reported as a real match.
    ; --------------------------------------------------------

    mov edx, OFFSET labelSentinelMissing
    call WriteString

    push numbersCount
    push OFFSET numbers
    push 8
    call LinearSearch_Sentinel

    call PrintSearchResult


    ; --------------------------------------------------------
    ; Binary Search
    ; Search for 11 -> expected index 5
    ; --------------------------------------------------------

    mov edx, OFFSET labelBinary
    call WriteString

    push numbersCount
    push OFFSET numbers
    push 11
    call BinarySearch

    call PrintSearchResult


    ; --------------------------------------------------------
    ; Binary Search
    ; Search for 12 -> expected "not found"
    ; --------------------------------------------------------

    mov edx, OFFSET labelBinaryMissing
    call WriteString

    push numbersCount
    push OFFSET numbers
    push 12
    call BinarySearch

    call PrintSearchResult


    call Crlf

    exit

main ENDP

END main