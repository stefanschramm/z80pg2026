monitor_copy:

copy_prompt_source:
	ld hl, str_copy_prompt_source
	call puts
	call get_hex16
	push hl
	jr nc, copy_prompt_destination
	cp 'q'
	jr z, copy_unwind_1
	jr copy_prompt_source

copy_prompt_destination:
	ld hl, str_copy_prompt_destination
	call puts
	call get_hex16
	push hl
	jr nc, copy_prompt_length
	cp 'q'
	jr z, copy_unwind_2
	jr copy_prompt_source

copy_prompt_length:
	ld hl, str_prompt_length
	call puts
	call get_hex16
	push hl
	jr nc, copy_start
	cp 'q'
	jr z, copy_unwind_3
	jr copy_prompt_length

copy_start:
	ld hl, str_copy_copying
	call puts
	pop bc ; length
	pop de ; destination
	pop hl ; source
	ldir
	ret

copy_unwind_3:
	pop hl
copy_unwind_2:
	pop hl
copy_unwind_1:
	pop hl
	ret

str_copy_prompt_source:
	db "\r\nSource address > \0"

str_copy_prompt_destination:
	db "\r\nDestination address > \0"

str_copy_copying:
	db "\r\nCopying...\0"
