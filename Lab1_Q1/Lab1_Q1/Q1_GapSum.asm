INCLUDE Irvine32.inc

.data
    arr WORD 0, 2, 5, 9, 10     ; non-decreasing WORD array

.code
main PROC
    mov eax, 0                  ; EAX = accumulated sum of gaps
    mov esi, 0                  ; ESI = byte offset (index into arr)
    mov ecx, 4                  ; ECX = number of gaps (5 elements - 1)

GapLoop:
    movzx ebx, arr[esi + 2]     ; EBX = arr[i+1]  (next element)
    movzx edx, arr[esi]         ; EDX = arr[i]    (current element)
    sub   ebx, edx              ; EBX = gap = next - current
    add   eax, ebx              ; EAX += gap
    add   esi, 2                ; advance by sizeof(WORD) = 2 bytes
    loop  GapLoop               ; dec ECX; jump if not zero

    ; EAX = 0x0000000A = 10 (visible via DumpRegs)
    call DumpRegs
    exit
main ENDP
END main