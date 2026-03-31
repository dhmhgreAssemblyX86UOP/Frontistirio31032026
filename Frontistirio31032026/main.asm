TITLE Find the average value of an array of DWORDs
INCLUDE Irvine32.inc

.data
array1 dword 1, 2, 3, 4, 5, 6, 7, 8  ; dword = 4 bytes = unsigned int
row_size = ($ - OFFSET array1) / 4 ; calculate the number of elements in a row
array_size1 = row_size
row_size_b = row_size * 4 ; calculate the size of a row in bytes
	   dword 1, 2, 3, 4, 5, 6, 7, 8  ; dword = 4 bytes = unsigned int
	   dword 1, 2, 3, 4, 5, 6, 7, 8  ; dword = 4 bytes = unsigned int
	   dword 1, 2, 3, 4, 5, 6, 7, 8  ; dword = 4 bytes = unsigned int
	   dword 1, 2, 3, 4, 5, 6, 7, 8  ; dword = 4 bytes = unsigned int
	   dword 1, 2, 3, 4, 5, 6, 7, 8  ; dword = 4 bytes = unsigned int
	   dword 1, 2, 3, 4, 5, 6, 7, 8  ; dword = 4 bytes = unsigned int
	   dword 1, 2, 3, 4, 5, 6, 7, 8  ; dword = 4 bytes = unsigned int
	   
array_size = ($ - OFFSET array1) / 4 ; calculate the number of elements in the array
array_rows = array_size / row_size ; calculate the number of rows in the array


message1 BYTE "The sum of the array is: ", 0
message2 BYTE "The average of the array is: ", 0
newline BYTE 0dh, 0ah, 0

.code
main PROC

; Sum the elements of the array
; sum = 0;
; for ( int i = 0; i < array_size; i++ ) {
;      sum += array1[i];
; }
; average = sum / array_size;

; Direct addressing mode: array1[i] = [array1 + 4]
; Indirect addressing mode: array1[i] = [esi]

mov ecx, array_rows
mov eax,0
mov esi, 0 ; row counter
loop_rows:

	push ecx ; save the row counter on the stack
	mov ecx,row_size
	mov edi, 0 ; column counter
	loop_columns:
		add eax, [array1 + esi + edi*4] ; sum += array1[i][j]
		inc edi
	loop loop_columns
	add esi, row_size_b ; move to the next row
	pop ecx ; restore the row counter from the stack
loop loop_rows

mov edx, OFFSET message1
call WriteString ; print the message starting at OFFSET message1
call WriteInt    ; print the content of eax
call Crlf

shr eax,6 ; divide the sum by the total number of elements (64) to get the average
mov edx,OFFSET message2
call WriteString ; print the message starting at OFFSET message2
call WriteInt    ; print the content of eax
call Crlf






mov ecx,array_size1
mov eax,0 ; sum = 0
;mov esi,0 ; i = 0
mov esi, OFFSET array1
mov edi,0
ccc:
	;add eax,[array1 + esi*4] ; sum += array1[i] 
	;add eax,[esi] ; *p
	add eax, [esi+edi*4]
	;inc esi					 ; i++  int *p;     *(p+1)
	;add esi,4
	inc edi
loop ccc
mov edx, OFFSET message1
call WriteString ; print the message starting at OFFSET message1
call WriteInt    ; print the content of eax

; Divide the sum by the number of elements to get the average
; division by power of 2 can be done with shift right (shr) instruction
; sum >> 3 is equivalent to sum / 8
shr eax,3

mov edx, OFFSET newline
call WriteString ; print a newline
call crlf
mov edx,OFFSET message2
call WriteString ; print the message starting at OFFSET message2
call WriteInt    ; print the content of eax

exit
main ENDP
END main