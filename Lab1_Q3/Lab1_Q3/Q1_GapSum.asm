INCLUDE Irvine32.inc

.data
    arr     DWORD 3 DUP(0)
    prompt  BYTE  "Enter 32-bit integer : ", 0
    sumMsg  BYTE  "The sum of 32-bit integrs is : ", 0

.code
main PROC
    ; ---------- Input Phase ----------
    mov esi, OFFSET arr         ; ESI = pointer to array start
    mov ecx, 3

InputLoop:
    mov  edx, OFFSET prompt
    call WriteString
    call ReadInt                ; EAX = signed 32-bit integer entered
    mov  [esi], eax             ; store in array
    add  esi, 4                 ; advance to next DWORD slot
    loop InputLoop

    ; ---------- Sum Phase ----------
    mov eax, 0                  ; EAX = running sum
    mov esi, OFFSET arr
    mov ecx, 3

SumLoop:
    add eax, [esi]
    add esi, 4
    loop SumLoop

    ; ---------- Output Phase ----------
    push eax                    ; save sum across WriteString call
    mov  edx, OFFSET sumMsg
    call WriteString
    pop  eax                    ; restore sum
    call WriteInt               ; displays with sign prefix e.g. +168
    call Crlf

    exit
main ENDP
END main