INCLUDE Irvine32.inc

.data
    prompt   BYTE "Enter mark (0-100): ", 0
    gradeMsg BYTE "Grade: ", 0

.code
;-----------------------------------------------
; GetGrade PROC
;   Receives : EAX = score (0..100)
;   Returns  : prints one grade letter to console
;-----------------------------------------------
GetGrade PROC
    cmp eax, 90
    jge PrintA              ; 90-100 -> A

    cmp eax, 80
    jge PrintB              ; 80-89  -> B

    cmp eax, 70
    jge PrintC              ; 70-79  -> C

    cmp eax, 60
    jge PrintD              ; 60-69  -> D
                            ; 0-59   -> F (fall through)
GradeF:
    mov al, 'F'
    call WriteChar
    ret

PrintA:
    mov al, 'A'
    call WriteChar
    ret

PrintB:
    mov al, 'B'
    call WriteChar
    ret

PrintC:
    mov al, 'C'
    call WriteChar
    ret

PrintD:
    mov al, 'D'
    call WriteChar
    ret

GetGrade ENDP

;-----------------------------------------------
main PROC
    mov  edx, OFFSET prompt
    call WriteString
    call ReadInt                ; EAX = score entered by user

    push eax                    ; save score (defensive — before Crlf/WriteString)
    call Crlf
    mov  edx, OFFSET gradeMsg
    call WriteString
    pop  eax                    ; restore score into EAX

    call GetGrade               ; prints the letter
    call Crlf

    exit
main ENDP
END main