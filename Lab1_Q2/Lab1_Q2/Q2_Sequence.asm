INCLUDE Irvine32.inc

.data
    N DWORD 8

.code
main PROC
    ; Register map:
    ; EDI = N (upper bound, constant)    ESI = outer: row starting value
    ; ECX = inner loop count             EBX = current number in row
    ; EAX = value fed to WriteDec        EDX = row width backup

    mov edi, N                  ; EDI = 8
    mov esi, 1                  ; ESI = 1 (first row starts at 1)

OuterLoop:
    cmp esi, edi
    jg  Done                    ; if row start > N, all rows done

    mov ecx, edi                ; ECX = N
    sub ecx, esi                ; ECX = N - rowStart
    inc ecx                     ; ECX = elements to print this row
    mov edx, ecx                ; EDX = row width (registers used!)

    mov ebx, esi                ; EBX = current number (= row start)

InnerLoop:
    mov eax, ebx                ; EAX = number to print
    call WriteDec               ; print EAX (all regs preserved by Irvine32)
    inc ebx                     ; advance to next number
    loop InnerLoop              ; dec ECX; repeat until zero

    call Crlf                   ; newline after each row
    inc  esi                    ; next row starts one higher
    jmp  OuterLoop

Done:
    exit
main ENDP
END main