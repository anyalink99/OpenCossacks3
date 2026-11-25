# Delphi 7 import directory layout

layout.render builds the directory and first-thunk tables, lays out each DLL name, emits hint/name records and computes WORD alignment. Its inputs are the module and symbol names in pe_inventory.json and the section RVA. The producer discards inventory addresses. Existing source declaration spellings are checked against this ordered import list. The inventory records the original game import contract.

The complete directory occupies 16,652 bytes. source_entries(root) emits the 5,552 structural bytes only. The remaining space contains names. verify.py checks a freshly linked Delphi program, compares the entire game directory, inverts the selected intervals and replays them into the whole image. Runtime import changes and edited game loading remain untested.
