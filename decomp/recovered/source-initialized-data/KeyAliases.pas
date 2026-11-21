unit KeyAliases;

interface

uses Windows;

type
  TKeyAlias = packed record
    Name: ShortString;
    VirtualKey: Byte;
  end;

const
  Aliases: array[1..41] of TKeyAlias = (
    (Name:'BKSP'; VirtualKey:VK_BACK),
    (Name:'BS'; VirtualKey:VK_BACK),
    (Name:'BACKSPACE'; VirtualKey:VK_BACK),
    (Name:'BREAK'; VirtualKey:VK_CANCEL),
    (Name:'CAPSLOCK'; VirtualKey:VK_CAPITAL),
    (Name:'CLEAR'; VirtualKey:VK_CLEAR),
    (Name:'DEL'; VirtualKey:VK_DELETE),
    (Name:'DELETE'; VirtualKey:VK_DELETE),
    (Name:'DOWN'; VirtualKey:VK_DOWN),
    (Name:'END'; VirtualKey:VK_END),
    (Name:'ENTER'; VirtualKey:VK_RETURN),
    (Name:'ESC'; VirtualKey:VK_ESCAPE),
    (Name:'ESCAPE'; VirtualKey:VK_ESCAPE),
    (Name:'F1'; VirtualKey:VK_F1),
    (Name:'F10'; VirtualKey:VK_F10),
    (Name:'F11'; VirtualKey:VK_F11),
    (Name:'F12'; VirtualKey:VK_F12),
    (Name:'F13'; VirtualKey:VK_F13),
    (Name:'F14'; VirtualKey:VK_F14),
    (Name:'F15'; VirtualKey:VK_F15),
    (Name:'F16'; VirtualKey:VK_F16),
    (Name:'F2'; VirtualKey:VK_F2),
    (Name:'F3'; VirtualKey:VK_F3),
    (Name:'F4'; VirtualKey:VK_F4),
    (Name:'F5'; VirtualKey:VK_F5),
    (Name:'F6'; VirtualKey:VK_F6),
    (Name:'F7'; VirtualKey:VK_F7),
    (Name:'F8'; VirtualKey:VK_F8),
    (Name:'F9'; VirtualKey:VK_F9),
    (Name:'HELP'; VirtualKey:VK_HELP),
    (Name:'HOME'; VirtualKey:VK_HOME),
    (Name:'INS'; VirtualKey:VK_INSERT),
    (Name:'LEFT'; VirtualKey:VK_LEFT),
    (Name:'NUMLOCK'; VirtualKey:VK_NUMLOCK),
    (Name:'PGDN'; VirtualKey:VK_NEXT),
    (Name:'PGUP'; VirtualKey:VK_PRIOR),
    (Name:'PRTSC'; VirtualKey:VK_PRINT),
    (Name:'RIGHT'; VirtualKey:VK_RIGHT),
    (Name:'SCROLLLOCK'; VirtualKey:VK_SCROLL),
    (Name:'TAB'; VirtualKey:VK_TAB),
    (Name:'UP'; VirtualKey:VK_UP)
  );

implementation
end.
