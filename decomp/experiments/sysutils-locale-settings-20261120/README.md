# Delphi SysUtils Locale and Calendar Settings

Installs GetFormatSettings initialization, GetMonthDayNames, calendar era enumeration, year-offset lookup, and language-group checking. The code compiles from [SysUtils.pas](../../recovered/pascal-fast-rtl-123/SysUtils.pas). Pascal, MAP, full CFG, relocations, and byte-exact replay are verified for every body.

Ownership of locale settings is confirmed by matching Windows selectors, writes of matching widths, and global field layout. For month and day names, all 38 source resource entries and their modules are verified. For calendar callbacks, Delphi MAP, native addresses, the EnumCalendarInfoA import, and stdcall ABI are confirmed. Resources and global data retain their native owners.

Building the full image with this batch follows [CONTRIBUTING.md](../../../CONTRIBUTING.md). Source-edit and modified-image behavior checks remain pending. The body historically labeled DateToStr at 0x40FC6C is deferred because Delphi source and the native function read different formatting fields.
