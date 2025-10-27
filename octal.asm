;; -----------------------------------------------------------------------------
;; This source file exports a procedure called 'octal' which allows one to get
;; the octal representation of a unsigned integer.
;;
;; It respects the System V ABI 64-bits convention and is intended to be
;; compiled to an object file using nasm, as follow :
;; $ nasm -f elf64 octal.s -o octal.o
;;
;; You may link this object file to some fun project, or include it via the
;; '%include' nasm macro in another assembly programming project.
;; -----------------------------------------------------------------------------

    BITS 64

    section .text

    ;; Makes the 'octal' procedure public.
    global octal

;; -----------------------------------------------------------------------------
;; Description :
;;   This procedure converts an unsigned 32-bits integer into its octal
;;   representation, recursively.
;;
;; Arguments :
;;   EDI (unsigned int) : the number to convert to its octal representation.
;;
;; Return :
;;   EAX (unsigned int)
;;
;; Used registers :
;;   EDI, RAX, RDX, RCX
;; -----------------------------------------------------------------------------
octal:
    ;; Prologue: setup the stack
    enter 0, 0

    ;; If the initial given number OR the recursive call argument is below or
    ;; equal to 0, we go to the end of the procedure.
    cmp edi, 0
    jbe .end

    ;; Get the modulo of the given number devided by 8.
    mov eax, edi
    and eax, 7
    mov edx, eax

    ;; Get the quotient of the given number devided by 8.
    mov eax, edi
    shr eax, 3

    ;; Saves the remainder (RDX) onto the stack. It will be retrieved later when
    ;; reassembling all the digits to the octal representation.
    push rdx

    ;; We repeat the process with the quotient. If it is 0, it will instantly
    ;; exit the procedure, leading to number reconstruction in the octal
    ;; representation, i.e., the instructions after the procedure call.
    mov edi, eax
    call octal

    ;; During the last call, eax is equal to 0, meaning that the result will not
    ;; be multiplied by ten, letting the caller actually do that operation. This
    ;; allows us to end with 142 instead of 1420 for instance (with EDI = 98).
    ;;
    ;; Multiplying by ten allows to reconstruct the number. Example with 0o142:
    ;; 0  (eax) * 10 (rcx) = 0,   + 1 (eax, from the stack) = 1
    ;; 1  (eax) * 10 (rcx) = 10,  + 4 (eax, from the stack) = 14
    ;; 14 (eax) * 10 (rcx) = 140, + 2 (eax, from the stack) = 142
    mov rcx, 10
    mul rcx
    mov edx, eax
    pop rax
    add eax, edx

.end:
    ;; Epilogue: reset the stack back to its original state.
    leave

    ret
