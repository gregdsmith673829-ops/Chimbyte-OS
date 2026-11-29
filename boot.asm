org 0x7C00 			;tells where the file will be ran in memory 
bits 16				; The bit mode 
	
%define ENDL 0x0D, 0x0A
; FAT 12 header

jmp short start
nop
;defining the stuff for the fat file system I think
bdb_oem:                  	db 'MSWIN4.1'                    ;8 bytes
bdb_byte_per_sector:     	dw 512    
bdb_sectors_per_cluster: 	db 1
bdb_reserved_sectors:     	dw 1
bdb_fat_count:            	db 2
bdb_dir_entries_count:    	dw 0E0h
bdb_total_sectors:        	dw 2880							 ;2880 * 512 = 1.44MB that is the storge sectors times bytes per sector
bdb_media_descriptor_type:  db 0F0h							 ; F0 = 3.5" floppy disk
bdb_sectors_per_fat:		dw 9							 ;9 sectors per fat
bdb_sectors_per_track:		dw 18
bdb_heads:					dw 2
bdb_hidden_sectors:			dd 0



start: 
      jmp main


; prints a string
puts: 
      push si
      push ax
      push bx


      
.loop:
      lodsb ;loads next char  in al
      or al, al ;if it is null
      jz .done
      


      mov ah, 0x0E
      mov bh, 0
      int 0x10
      
      jmp .loop



.done:
      pop ax
      pop si
      ret




main:
     ; setup data segment
     
     mov ax, 0 ; can't write to de/es directly
     mov ds, ax
     mov es, ax
     ; set up stack
     
     mov ss, ax
     mov sp, 0x7C00 ;stack grows downward

     ;print line
     mov si, msg_hello
     call puts


     hltz 

     
.halt:
     jmp .halt  ;sends it back aka puts in an infinte loop 



msg_hello: db 'Wellcome to Chimbyte', ENDL, 0
; The times is like a loop and $-$$ gives the number of bytes
times 510-($-$$) db 0 		;Fills the remaining bytes with 0s until 510
;leaving 2 bytes left
dw 0AA55h					;The last 2 bytes of the file are 0AA55h 
;because this makes that and the leagcy BIOS looks for the 0AA55h to run

