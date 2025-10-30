    {
NIM_1 : 251401084
NIM_2 : 251401081
}

uses crt;

var
(* deklarasikan variabel yang diperlukan *)
    tingkat, angkaRahasia, tebakan, batas, kesempatan, skor: integer;
    benar: boolean;

begin
    clrscr;

    writeln('=== GAME TEBAK ANGKA ===');
    writeln;

    (* Tampilkan pilihan tingkat kesulitan *)
    (* Input tingkat kesulitan dan validasi agar hanya 1, 2, atau 3 yang diterima *)

    (* Tentukan batas angka sesuai tingkat kesulitan menggunakan operasi kondisi *)

    (* Input angka rahasia dari pemain 1 dan pastikan berada dalam rentang yang sesuai *)

    (* Gunakan perulangan untuk proses tebakan pemain 2 *)
        (* Input tebakan dan validasi agar berada dalam rentang yang benar *)
        (* Bandingkan tebakan dengan angka rahasia *)
        (* Jika tebakan terlalu kecil, tampilkan pesan “Terlalu kecil!” *)
        (* Jika tebakan terlalu besar, tampilkan pesan “Terlalu besar!” *)
        (* Jika tebakan benar, hitung skor berdasarkan sisa kesempatan dan tampilkan pesan kemenangan *)

    (* Kurangi jumlah kesempatan setiap kali salah menebak *)

    (* Jika kesempatan habis, tampilkan pesan kekalahan dan angka rahasia *)

    writeln('Pilih tingkat kesulitan:');
    writeln('1. Mudah (1-10)');
    writeln('2. Sedang (1-50)');
    writeln('3. Sulit (1-100)');

    repeat
        write('Masukkan pilihan (1-3): ');
        readln(tingkat);
    until (tingkat >= 1) and (tingkat <= 3);

    case tingkat of
        1: batas := 10;
        2: batas := 50;
        3: batas := 100;
    end;

    write('Pemain 1, masukkan angka rahasia (1-', batas, '): ');
    readln(angkaRahasia);

    while (angkaRahasia < 1) or (angkaRahasia > batas) do
    begin
        write('Input tidak valid! Masukkan angka antara 1 dan ', batas, ': ');
        readln(angkaRahasia);
    end;

    clrscr;
    kesempatan := 5;
    benar := false;

    while (kesempatan > 0) and (not benar) do
    begin
        writeln('Kesempatan tersisa: ', kesempatan);
        write('Tebakan pemain 2: ');
        readln(tebakan);

        if (tebakan < 1) or (tebakan > batas) then
        begin
            writeln('Input tidak valid! Masukkan angka antara 1 dan ', batas, '.');
            writeln;
            continue;  (* kesempatan tidak berkurang *)
        end;

        if tebakan < angkaRahasia then
        begin
            writeln('Terlalu kecil!');
        end
        else if tebakan > angkaRahasia then
        begin
            writeln('Terlalu besar!');
        end
        else
        begin
            benar := true;
            skor := 100 - ((5 - kesempatan) * 20);
            writeln('Benar! Jawabannya adalah ', angkaRahasia, '. Skor kamu: ', skor);
        end;

        if not benar then
        begin
            kesempatan := kesempatan - 1;
            writeln;
        end;
    end;

    if not benar then
        writeln('Kesempatan habis! Jawabannya adalah ', angkaRahasia, '.');

end.