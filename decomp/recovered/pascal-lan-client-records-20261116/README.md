# LAN client records

Edit `LanClientRecords.pas` for client record lookup by index or client ID,
metadata reads, and player name updates. Root, record manager and record objects
are borrowed native-owned instances; do not allocate, copy or free them as
owning objects. Manager count and item lookup remain native boundaries.
The native client record uses the same string field for the Host and Name
callbacks; the source reflects that observed alias. Invalid indices return
zero or an empty string, and the setter performs no write.
Run the guarded stage verifier, then the full mixed EXE checkpoint. Edited
network behavior remains untested.
