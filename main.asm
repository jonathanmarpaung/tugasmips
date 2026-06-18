.data
    labelPanjang: .asciiz "\n\nInput panjang: "
    labelLebar: .asciiz "Input lebar: "
    labelKeluar: .asciiz "\n\nProgram berhenti ketika bilangan panjang = 2002!"
    labelInvalid: .asciiz "Masukan harus bernilai positif dan tidak nol!\n"
    labelKelompok: .asciiz "IGNATIUS JUAN NATHANAEL/ 103012500370\nJONATHAN GILBERT MARPAUNG/ 103012530068\nALESSANDRO ZULFAQQAR HARAHAP/ 103012500178\nMUHAMMAD SULTHON ALKHAYYIS/ 103012500169"
    labelBesar: .asciiz "Jenis persegi panjang: Besar\n"
    labelSedang: .asciiz "Jenis persegi panjang: Sedang\n"
    labelKecil: .asciiz "Jenis persegi panjang: Kecil\n"
.text
main:
    la $a0, labelKelompok       # $a0 di-isi dengan alamat "labelKelompok"
    jal print_label             # memanggil fungsi "print_label"

    la $a0, labelKeluar         # mengubah argumen di $a0 menjadi address "labelKeluar"
    jal print_label             # memanggil fugsi "print_label"

main_max:
    jal input                   # memanggil fungsi "input"

    li $t0, -1                  # set $t0 menjadi -1
    beq $v0, $t0, main_exit     # jika $v0 sama dengan $t0 maka loncat ke label "main_exit"

    jal hitung_luas             # memanggil fungsi "hitung_luas"
    
    jal hasil                   # memanggil fungsi "hasil"
    
    j main_max                  # kembali ke label "main_max"

main_exit:
    li $v0, 10                  # $v0 = 10 digunakan untuk exit
    syscall                     # eksekusi perintah ke OS

print_label:
    li $v0, 4                   # $v0 = 4 untuk kode print integer
    syscall                     # eksekusi perintah ke OS
    jr $ra                      # kembali dari sebuah fungsi ke program sebelumnya

input:
    addi $sp, $sp, -4           # membuat tempat di stack pointer sebanyak 4 byte
    sw $ra, 0($sp)              # simpan register $ra ke $sp di offset 0

input_panjang:
    la $a0, labelPanjang        # $a0 di-isi dengan alamat "labelPanjang"
    jal print_label
    
    li $v0, 5                   # $v0 = 5 digunakan untuk kode input integer
    syscall                     # eksekusi perintah ke OS
    move $t0, $v0               # $t0 di-isi dengan hasil input di register $v0

    li $t1, 2002                # $t1 diset menjadi 2002
    beq $t0, $t1, input_if_exit # jika $t0 sama dengan $t1 lompat ke label "input_if_exit"

    slt $t1, $zero, $t0         # $t1 = $zero < $t0
    bne $t1, $zero, input_lebar # $t1 tidak sama dengan $zero maka lompat ke "input_lebar"

    la $a0, labelInvalid        # $a0 di-isi dengan address "labelInvalid"
    jal print_label             # panggil fungsi "print_label"
    j input_panjang             # kembali ke label "input_panjang"

input_lebar:
    la $a0, labelLebar          # $a0 di-isi dengan alamat "labelLebar"
    jal print_label             # memanggil fungsi "print_label"

    li $v0, 5                   # $v0 = 5 digunakan untuk kode input integer
    syscall                     # eksekusi perintah ke OS
    move $t1, $v0               # $t0 di-isi dengan hasil input di register $v0

    slt $t2, $zero, $t1         # $t1 = $zero < $t0
    bne $t2, $zero, input_return# $t2 tidak sama dengan $zero maka lompat ke "input_lebar"

    la $a0, labelInvalid        # $a0 di-isi dengan address "labelInvalid"
    jal print_label             # panggil fungsi "print_label"
    j input_lebar               # kembali ke label "input_lebar"

input_return:   
    move $v0, $t0               # mengisi return1 ($v0) dengan isi di register %t0
    move $v1, $t1               # mengisi return2 ($v1) dengan isi di register %t1
    j input_akhir               # jump ke "input_akhir"

input_if_exit:
    li $v0, -1                  # set $v0 menjadi -1. "-1" kode untuk exit
    
input_akhir:    
    lw $ra, 0($sp)              # mengambil nilai $ra pada $sp
    addi $sp, $sp, 4            # tutup kembali $sp
    jr $ra                      # kembali dari sebuah fungsi ke program utama
    
hitung_luas:    
    move $t0, $zero             # inisiasi $t0 = 0 
    move $t1, $v0               # $t1 diisi dengan $v0 (panjang)
kali:   
    beq $t1, $zero, exit        # jika $t1 (panjang) = 0 lompat ke exit
    add $t0, $t0, $v1           # tambahkan isi $t0 dengan isi $v1 (bilangan I)
    addi $t1, $t1, -1           # kurangi bilangan pengali dengan 1
    j kali                      # jump ke kali
exit:   
    or $v0, $zero, $t0          # $v0 berisi hasil perhitungan setelah $t0 di or dengan $zero
    jr $ra                      # kembali dari sebuah fungsi ke program utama

hasil:
    addi $sp, $sp, -4           # membuat tempat di stack pointer sebanyak 4 byte
    sw $ra, 0($sp)              # simpan register $ra ke $sp di offset 0
cek_hasil:
    move $t0, $v0
    li $t1, 100                 # $t1 diset menjadi 100
    li $t2, 500                 # $t1 diset menjadi 500
    blt $t0, $t1, Output_kecil  # $t0 tidak sama dengan $t1 maka lompat ke "output_kecil"
    bgt $t0, $t2, Output_besar  # $t0 tidak sama dengan $t2 maka lompat ke "output_Besar"
    
    la $a0, labelSedang         # $a0 di-isi dengan alamat "labelSedang"
    jal print_label             # memanggil fungsi "print_label"
    
    li $v0, 1                   # menampilkan hasil ke layar
    move $a0, $t0               # memindahkan isi $t0 ke $a0
    syscall                     # eksekusi perintah ke OS
    j selesai                   # kembali ke label "selesai"

Output_kecil:
    la $a0, labelKecil          # $a0 di-isi dengan alamat "labelKecil"
    jal print_label             # memanggil fungsi "print_label"

    li $v0, 1                   # menampilkan hasil ke layar
    move $a0, $t0               # memindahkan isi $t0 ke $a0
    syscall                     # eksekusi perintah ke OS
    j selesai                   # kemabli ke label "selesai"

Output_besar:
    la $a0, labelBesar          # $a0 di-isi dengan alamat "labelBesar"
    jal print_label             # memanggil fungsi "print_label"

    li $v0, 1                   # $v0 = 1, digunakan untuk kode print integer
    move $a0, $t0               # memindahkan isi $t0 ke $a0
    syscall                     # eksekusi perintah ke OS
    j selesai                   # kemabli ke label "selesai"
    
selesai:
    lw $ra, 0($sp)              # mengambil nilai $ra pada $sp
    addi $sp, $sp, 4            # tutup kembali $sp
    jr $ra                      # kembali dari sebuah fungsi ke program utama
