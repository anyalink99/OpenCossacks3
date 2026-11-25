unit MnemonicRegistry;

interface

type
  TX64_LibMnemonics = class
    function AddForm(const Description: AnsiString): TX64_LibMnemonics;
  end;
  TX64_Library = class
    constructor Create;
    function GroupFor(const Name: AnsiString): TX64_LibMnemonics;
  end;

var
  Mnemonics: TX64_Library;

implementation

{ The link proof binds these call boundaries to the game implementations. }
constructor TX64_Library.Create;
begin
end;

function TX64_Library.GroupFor(const Name: AnsiString): TX64_LibMnemonics;
begin
  Result := nil;
end;

function TX64_LibMnemonics.AddForm(const Description: AnsiString): TX64_LibMnemonics;
begin
  Result := Self;
end;

initialization
  Mnemonics := TX64_Library.Create;
  Mnemonics.GroupFor('mov.s')
    .AddForm('args: gr_8,  gr_8   code: $8A   prefix:      modRM:"/r"')
    .AddForm('args: gr_8,   m_8   code: $8A   prefix:      modRM:"/r"')
    .AddForm('args: gr_8,   c_8   code: $B0   prefix:      modRM:"/+"')
    .AddForm('args:  m_8,  gr_8   code: $88   prefix:      modRM:"/r"')
    .AddForm('args:  m_8,   c_8   code: $C6   prefix:      modRM:"/0"')
    .AddForm('args: gr_16, gr_16  code: $8B   prefix: prOperand  modRM:"/r"')
    .AddForm('args: gr_16,  m_16  code: $8B   prefix: prOperand  modRM:"/r"')
    .AddForm('args: gr_16,  c_16  code: $B8   prefix: prOperand  modRM:"/+"')
    .AddForm('args:  m_16, gr_16  code: $89   prefix: prOperand  modRM:"/r"')
    .AddForm('args:  m_16,  c_16  code: $C7   prefix: prOperand  modRM:"/0"')
    .AddForm('args: gr_32, gr_32  code: $8B   prefix:      modRM:"/r"')
    .AddForm('args: gr_32,  m_32  code: $8B   prefix:      modRM:"/r"')
    .AddForm('args: gr_32,  c_32  code: $B8   prefix:      modRM:"/+"')
    .AddForm('args:  m_32, gr_32  code: $89   prefix:      modRM:"/r"')
    .AddForm('args:  m_32,  c_32  code: $C7   prefix:      modRM:"/0"')
    .AddForm('args: gr_16, gr_8   code: $0FBE prefix: prOperand  modRM:"/r"')
    .AddForm('args: gr_16,  m_8   code: $0FBE prefix: prOperand  modRM:"/r"')
    .AddForm('args: gr_32, gr_8   code: $0FBE prefix:      modRM:"/r"')
    .AddForm('args: gr_32,  m_8   code: $0FBE prefix:      modRM:"/r"')
    .AddForm('args: gr_32, gr_16  code: $0FBF prefix:      modRM:"/r"')
    .AddForm('args: gr_32,  m_16  code: $0FBF prefix:      modRM:"/r"');
  Mnemonics.GroupFor('mov.u')
    .AddForm('args: gr_8,  gr_8   code: $8A   prefix:      modRM:"/r"')
    .AddForm('args: gr_8,   m_8   code: $8A   prefix:      modRM:"/r"')
    .AddForm('args: gr_8,   c_8   code: $B0   prefix:      modRM:"/+"')
    .AddForm('args:  m_8,  gr_8   code: $88   prefix:      modRM:"/r"')
    .AddForm('args:  m_8,   c_8   code: $C6   prefix:      modRM:"/0"')
    .AddForm('args: gr_16, gr_16  code: $8B   prefix: prOperand  modRM:"/r"')
    .AddForm('args: gr_16,  m_16  code: $8B   prefix: prOperand  modRM:"/r"')
    .AddForm('args: gr_16,  c_16  code: $B8   prefix: prOperand  modRM:"/+"')
    .AddForm('args:  m_16, gr_16  code: $89   prefix: prOperand  modRM:"/r"')
    .AddForm('args:  m_16,  c_16  code: $C7   prefix: prOperand  modRM:"/0"')
    .AddForm('args: gr_32, gr_32  code: $8B   prefix:      modRM:"/r"')
    .AddForm('args: gr_32,  m_32  code: $8B   prefix:      modRM:"/r"')
    .AddForm('args: gr_32,  c_32  code: $B8   prefix:      modRM:"/+"')
    .AddForm('args:  m_32, gr_32  code: $89   prefix:      modRM:"/r"')
    .AddForm('args:  m_32,  c_32  code: $C7   prefix:      modRM:"/0"')
    .AddForm('args: gr_16, gr_8   code: $0FB6 prefix: prOperand  modRM:"/r"')
    .AddForm('args: gr_16,  m_8   code: $0FB6 prefix: prOperand  modRM:"/r"')
    .AddForm('args: gr_32, gr_8   code: $0FB6 prefix:      modRM:"/r"')
    .AddForm('args: gr_32,  m_8   code: $0FB6 prefix:      modRM:"/r"')
    .AddForm('args: gr_32, gr_16  code: $0FB7 prefix:      modRM:"/r"')
    .AddForm('args: gr_32,  m_16  code: $0FB7 prefix:      modRM:"/r"');
  Mnemonics.GroupFor('nop')
    .AddForm('code: $90');
  Mnemonics.GroupFor('push')
    .AddForm('args:  c_8   code: $6A prefix:      modRM:')
    .AddForm('args:  m_16  code: $FF prefix: prOperand  modRM:"/6"')
    .AddForm('args: gr_16  code: $50 prefix: prOperand  modRM:"/+"')
    .AddForm('args:  c_16  code: $68 prefix: prOperand  modRM:')
    .AddForm('args:  m_32  code: $FF prefix:      modRM:"/6"')
    .AddForm('args: gr_32  code: $50 prefix:      modRM:"/+"')
    .AddForm('args:  c_32  code: $68 prefix:      modRM:');
  Mnemonics.GroupFor('pop')
    .AddForm('args:  m_16  code: $8F prefix: prOperand  modRM:"/0"')
    .AddForm('args: gr_16  code: $58 prefix: prOperand  modRM:"/+"')
    .AddForm('args:  m_32  code: $8F prefix:      modRM:"/0"')
    .AddForm('args: gr_32  code: $58 prefix:      modRM:"/+"');
  Mnemonics.GroupFor('lea')
    .AddForm('args: gr_16,  m_16  code: $8D prefix: prOperand  modRM:"/r"')
    .AddForm('args: gr_32,  m_32  code: $8D prefix:      modRM:"/r"');
  Mnemonics.GroupFor('i.add')
    .AddForm('args: gr_8,  gr_8   code: $02 prefix:     modRM:"/r"')
    .AddForm('args: gr_8,   m_8   code: $02 prefix:     modRM:"/r"')
    .AddForm('args: gr_8,   c_8   code: $80 prefix:     modRM:"/0"')
    .AddForm('args:  m_8,   c_8   code: $80 prefix:     modRM:"/0"')
    .AddForm('args:  m_8,  gr_8   code: $00 prefix:     modRM:"/r"')
    .AddForm('args: gr_16, gr_16  code: $03 prefix: prOperand modRM:"/r"')
    .AddForm('args: gr_16,  m_16  code: $03 prefix: prOperand modRM:"/r"')
    .AddForm('args: gr_16,  c_16  code: $81 prefix: prOperand modRM:"/0"')
    .AddForm('args:  m_16,  c_16  code: $81 prefix: prOperand modRM:"/0"')
    .AddForm('args:  m_16, gr_16  code: $01 prefix: prOperand modRM:"/r"')
    .AddForm('args: gr_32, gr_32  code: $03 prefix:     modRM:"/r"')
    .AddForm('args: gr_32,  m_32  code: $03 prefix:     modRM:"/r"')
    .AddForm('args: gr_32,  c_32  code: $81 prefix:     modRM:"/0"')
    .AddForm('args:  m_32,  c_32  code: $81 prefix:     modRM:"/0"')
    .AddForm('args:  m_32, gr_32  code: $01 prefix:     modRM:"/r"');
  Mnemonics.GroupFor('i.sub')
    .AddForm('args: gr_8,  gr_8   code: $2A prefix:     modRM:"/r"')
    .AddForm('args: gr_8,   m_8   code: $2A prefix:     modRM:"/r"')
    .AddForm('args: gr_8,   c_8   code: $80 prefix:     modRM:"/5"')
    .AddForm('args:  m_8,   c_8   code: $80 prefix:     modRM:"/5"')
    .AddForm('args:  m_8,  gr_8   code: $28 prefix:     modRM:"/r"')
    .AddForm('args: gr_16, gr_16  code: $2B prefix: prOperand modRM:"/r"')
    .AddForm('args: gr_16,  m_16  code: $2B prefix: prOperand modRM:"/r"')
    .AddForm('args: gr_16,  c_16  code: $81 prefix: prOperand modRM:"/5"')
    .AddForm('args:  m_16,  c_16  code: $81 prefix: prOperand modRM:"/5"')
    .AddForm('args:  m_16, gr_16  code: $29 prefix: prOperand modRM:"/r"')
    .AddForm('args: gr_32, gr_32  code: $2B prefix:     modRM:"/r"')
    .AddForm('args: gr_32,  m_32  code: $2B prefix:     modRM:"/r"')
    .AddForm('args: gr_32,  c_32  code: $81 prefix:     modRM:"/5"')
    .AddForm('args:  m_32,  c_32  code: $81 prefix:     modRM:"/5"')
    .AddForm('args:  m_32, gr_32  code: $29 prefix:     modRM:"/r"');
  Mnemonics.GroupFor('i.mul.u')
    .AddForm('args: gr_8   code: $F6 prefix:     modRM:"/4"')
    .AddForm('args:  m_8   code: $F6 prefix:     modRM:"/4"')
    .AddForm('args: gr_16  code: $F7 prefix: prOperand modRM:"/4"')
    .AddForm('args:  m_16  code: $F7 prefix: prOperand modRM:"/4"')
    .AddForm('args: gr_32  code: $F7 prefix:     modRM:"/4"')
    .AddForm('args:  m_32  code: $F7 prefix:     modRM:"/4"');
  Mnemonics.GroupFor('i.mul.s')
    .AddForm('args: gr_8           code: $F6   prefix:     modRM:"/5"')
    .AddForm('args:  m_8           code: $F6   prefix:     modRM:"/5"')
    .AddForm('args: gr_16          code: $F7   prefix: prOperand modRM:"/5"')
    .AddForm('args:  m_16          code: $F7   prefix: prOperand modRM:"/5"')
    .AddForm('args: gr_16,  gr_16  code: $0FAF prefix: prOperand modRM:"/r"')
    .AddForm('args: gr_16,   m_16  code: $0FAF prefix: prOperand modRM:"/r"')
    .AddForm('args: gr_16,   c_16  code: $69   prefix: prOperand modRM:"/r"')
    .AddForm('args: gr_32          code: $F7   prefix:     modRM:"/5"')
    .AddForm('args:  m_32          code: $F7   prefix:     modRM:"/5"')
    .AddForm('args: gr_32,  gr_32  code: $0FAF prefix:     modRM:"/r"')
    .AddForm('args: gr_32,   m_32  code: $0FAF prefix:     modRM:"/r"')
    .AddForm('args: gr_32,   c_32  code: $69   prefix:     modRM:"/r"');
  Mnemonics.GroupFor('i.div.u')
    .AddForm('args: gr_8   code: $F6 prefix:     modRM:"/6"')
    .AddForm('args:  m_8   code: $F6 prefix:     modRM:"/6"')
    .AddForm('args: gr_16  code: $F7 prefix: prOperand modRM:"/6"')
    .AddForm('args:  m_16  code: $F7 prefix: prOperand modRM:"/6"')
    .AddForm('args: gr_32  code: $F7 prefix:     modRM:"/6"')
    .AddForm('args:  m_32  code: $F7 prefix:     modRM:"/6"');
  Mnemonics.GroupFor('i.div.s')
    .AddForm('args: gr_8   code: $F6 prefix:     modRM:"/7"')
    .AddForm('args:  m_8   code: $F6 prefix:     modRM:"/7"')
    .AddForm('args: gr_16  code: $F7 prefix: prOperand modRM:"/7"')
    .AddForm('args:  m_16  code: $F7 prefix: prOperand modRM:"/7"')
    .AddForm('args: gr_32  code: $F7 prefix:     modRM:"/7"')
    .AddForm('args:  m_32  code: $F7 prefix:     modRM:"/7"');
  Mnemonics.GroupFor('i.extend.s')
    .AddForm('args:  ax  code: $98')
    .AddForm('args: eax  code: $99');
  Mnemonics.GroupFor('int3')
    .AddForm('code: $CC prefix: modRM:');
  Mnemonics.GroupFor('ret')
    .AddForm('args:  c_16   code: $C2 prefix: modRM:')
    .AddForm('args:         code: $C3 prefix: modRM:');
  Mnemonics.GroupFor('call')
    .AddForm('args:  c_16   code: $E8 prefix: prOperand  modRM:')
    .AddForm('args:  c_32   code: $E8 prefix:      modRM:')
    .AddForm('args: gr_32   code: $FF prefix:      modRM:"/2"')
    .AddForm('args:  m_32   code: $FF prefix:      modRM:"/2"');
  Mnemonics.GroupFor('jmp')
    .AddForm('args:  c_8   code: $EB prefix:      modRM:')
    .AddForm('args:  m_16  code: $FF prefix: prAddress  modRM:"/4"')
    .AddForm('args: gr_16  code: $FF prefix: prAddress  modRM:"/4"')
    .AddForm('args:  c_16  code: $E9 prefix: prAddress  modRM:')
    .AddForm('args:  m_32  code: $FF prefix:      modRM:"/4"')
    .AddForm('args: gr_32  code: $FF prefix:      modRM:"/4"')
    .AddForm('args:  c_32  code: $E9 prefix:      modRM:');
  Mnemonics.GroupFor('cmp')
    .AddForm('args:  m_8,  gr_8   code: $38 prefix:     modRM:"/r"')
    .AddForm('args:  m_8,   c_8   code: $80 prefix:     modRM:"/7"')
    .AddForm('args: gr_8,  gr_8   code: $38 prefix:     modRM:"/r"')
    .AddForm('args: gr_8,   m_8   code: $3A prefix:     modRM:"/r"')
    .AddForm('args: gr_8,   c_8   code: $80 prefix:     modRM:"/7"')
    .AddForm('args:  m_16,  c_8   code: $83 prefix: prOperand modRM:"/7"')
    .AddForm('args:  m_16,  c_16  code: $81 prefix: prOperand modRM:"/7"')
    .AddForm('args:  m_16, gr_16  code: $39 prefix: prOperand modRM:"/r"')
    .AddForm('args: gr_16,  c_8   code: $83 prefix: prOperand modRM:"/7"')
    .AddForm('args: gr_16,  c_16  code: $81 prefix: prOperand modRM:"/7"')
    .AddForm('args: gr_16,  m_16  code: $3B prefix: prOperand modRM:"/r"')
    .AddForm('args: gr_16, gr_16  code: $39 prefix: prOperand modRM:"/r"')
    .AddForm('args:  m_32, gr_32  code: $39 prefix:     modRM:"/r"')
    .AddForm('args:  m_32,  c_8   code: $83 prefix:     modRM:"/7"')
    .AddForm('args:  m_32,  c_32  code: $81 prefix:     modRM:"/7"')
    .AddForm('args: gr_32,  c_8   code: $83 prefix:     modRM:"/7"')
    .AddForm('args: gr_32,  c_32  code: $81 prefix:     modRM:"/7"')
    .AddForm('args: gr_32,  m_32  code: $3B prefix:     modRM:"/r"')
    .AddForm('args: gr_32, gr_32  code: $39 prefix:     modRM:"/r"');
  Mnemonics.GroupFor('sahf')
    .AddForm('code: $9E');
  Mnemonics.GroupFor('je')
    .AddForm('args:  c_8   code: $74   prefix:      modRM:')
    .AddForm('args:  c_16  code: $0F84 prefix: prAddress  modRM:')
    .AddForm('args:  c_32  code: $0F84 prefix:      modRM:');
  Mnemonics.GroupFor('jne')
    .AddForm('args:  c_8   code: $75   prefix:      modRM:')
    .AddForm('args:  c_16  code: $0F85 prefix: prAddress  modRM:')
    .AddForm('args:  c_32  code: $0F85 prefix:      modRM:');
  Mnemonics.GroupFor('jle')
    .AddForm('args:  c_8   code: $7E   prefix:      modRM:')
    .AddForm('args:  c_16  code: $0F8E prefix: prAddress  modRM:')
    .AddForm('args:  c_32  code: $0F8E prefix:      modRM:');
  Mnemonics.GroupFor('jbe')
    .AddForm('args:  c_8   code: $76   prefix:      modRM:')
    .AddForm('args:  c_16  code: $0F86 prefix: prAddress  modRM:')
    .AddForm('args:  c_32  code: $0F86 prefix:      modRM:');
  Mnemonics.GroupFor('jl')
    .AddForm('args:  c_8   code: $7C   prefix:      modRM:')
    .AddForm('args:  c_16  code: $0F8C prefix: prAddress  modRM:')
    .AddForm('args:  c_32  code: $0F8C prefix:      modRM:');
  Mnemonics.GroupFor('jb')
    .AddForm('args:  c_8   code: $72   prefix:      modRM:')
    .AddForm('args:  c_16  code: $0F82 prefix: prAddress  modRM:')
    .AddForm('args:  c_32  code: $0F82 prefix:      modRM:');
  Mnemonics.GroupFor('jge')
    .AddForm('args:  c_8   code: $7D   prefix:      modRM:')
    .AddForm('args:  c_16  code: $0F8D prefix: prAddress  modRM:')
    .AddForm('args:  c_32  code: $0F8D prefix:      modRM:');
  Mnemonics.GroupFor('jae')
    .AddForm('args:  c_8   code: $73   prefix:      modRM:')
    .AddForm('args:  c_16  code: $0F83 prefix: prAddress  modRM:')
    .AddForm('args:  c_32  code: $0F83 prefix:      modRM:');
  Mnemonics.GroupFor('jg')
    .AddForm('args:  c_8   code: $7F   prefix:      modRM:')
    .AddForm('args:  c_16  code: $0F8F prefix: prAddress  modRM:')
    .AddForm('args:  c_32  code: $0F8F prefix:      modRM:');
  Mnemonics.GroupFor('ja')
    .AddForm('args:  c_8   code: $77   prefix:      modRM:')
    .AddForm('args:  c_16  code: $0F87 prefix: prAddress  modRM:')
    .AddForm('args:  c_32  code: $0F87 prefix:      modRM:');
  Mnemonics.GroupFor('not')
    .AddForm('args:  gr_8   code: $F6   prefix:      modRM:"/2"')
    .AddForm('args:   m_8   code: $F6   prefix:      modRM:"/2"')
    .AddForm('args: gr_16   code: $F7   prefix: prAddress  modRM:"/2"')
    .AddForm('args:  m_16   code: $F7   prefix: prAddress  modRM:"/2"')
    .AddForm('args: gr_32   code: $F7   prefix:      modRM:"/2"')
    .AddForm('args:  m_32   code: $F7   prefix:      modRM:"/2"')
    .AddForm('args: gr_64   code: $F7   prefix:      modRM:"/2"')
    .AddForm('args:  m_64   code: $F7   prefix:      modRM:"/2"');
  Mnemonics.GroupFor('and')
    .AddForm('args:   al,    c_8   code: $24   prefix:      modRM:""')
    .AddForm('args:   ax,   c_16   code: $25   prefix: prAddress  modRM:""')
    .AddForm('args:  eax,   c_32   code: $25   prefix:      modRM:""')
    .AddForm('args:  gr_8,   c_8   code: $80   prefix:      modRM:"/4"')
    .AddForm('args: gr_16,  c_16   code: $81   prefix: prAddress  modRM:"/4"')
    .AddForm('args: gr_32,  c_32   code: $81   prefix:      modRM:"/4"')
    .AddForm('args:   m_8,   c_8   code: $80   prefix:      modRM:"/4"')
    .AddForm('args:  m_16,  c_16   code: $81   prefix: prAddress  modRM:"/4"')
    .AddForm('args:  m_32,  c_32   code: $81   prefix:      modRM:"/4"')
    .AddForm('args: gr_16,   c_8   code: $83   prefix: prAddress  modRM:"/4"')
    .AddForm('args: gr_32,   c_8   code: $83   prefix:      modRM:"/4"')
    .AddForm('args:  m_16,   c_8   code: $83   prefix: prAddress  modRM:"/4"')
    .AddForm('args:  m_32,   c_8   code: $83   prefix:      modRM:"/4"')
    .AddForm('args:  gr_8,  gr_8   code: $20   prefix:      modRM:"/r"')
    .AddForm('args: gr_16, gr_16   code: $21   prefix: prAddress  modRM:"/r"')
    .AddForm('args: gr_32, gr_32   code: $21   prefix:      modRM:"/r"')
    .AddForm('args:   m_8,  gr_8   code: $20   prefix:      modRM:"/r"')
    .AddForm('args:  m_16, gr_16   code: $21   prefix: prAddress  modRM:"/r"')
    .AddForm('args:  m_32, gr_32   code: $21   prefix:      modRM:"/r"')
    .AddForm('args:  gr_8,   m_8   code: $22   prefix:      modRM:"/r"')
    .AddForm('args: gr_16,  m_16   code: $23   prefix: prAddress  modRM:"/r"')
    .AddForm('args: gr_32,  m_32   code: $23   prefix:      modRM:"/r"');
  Mnemonics.GroupFor('or')
    .AddForm('args:   al,    c_8   code: $0C   prefix:      modRM:""')
    .AddForm('args:   ax,   c_16   code: $0D   prefix: prAddress  modRM:""')
    .AddForm('args:  eax,   c_32   code: $0D   prefix:      modRM:""')
    .AddForm('args:  gr_8,   c_8   code: $80   prefix:      modRM:"/1"')
    .AddForm('args: gr_16,  c_16   code: $81   prefix: prAddress  modRM:"/1"')
    .AddForm('args: gr_32,  c_32   code: $81   prefix:      modRM:"/1"')
    .AddForm('args:   m_8,   c_8   code: $80   prefix:      modRM:"/1"')
    .AddForm('args:  m_16,  c_16   code: $81   prefix: prAddress  modRM:"/1"')
    .AddForm('args:  m_32,  c_32   code: $81   prefix:      modRM:"/1"')
    .AddForm('args: gr_16,   c_8   code: $83   prefix: prAddress  modRM:"/1"')
    .AddForm('args: gr_32,   c_8   code: $83   prefix:      modRM:"/1"')
    .AddForm('args:  m_16,   c_8   code: $83   prefix: prAddress  modRM:"/1"')
    .AddForm('args:  m_32,   c_8   code: $83   prefix:      modRM:"/1"')
    .AddForm('args:  gr_8,  gr_8   code: $08   prefix:      modRM:"/r"')
    .AddForm('args: gr_16, gr_16   code: $09   prefix: prAddress  modRM:"/r"')
    .AddForm('args: gr_32, gr_32   code: $09   prefix:      modRM:"/r"')
    .AddForm('args:   m_8,  gr_8   code: $08   prefix:      modRM:"/r"')
    .AddForm('args:  m_16, gr_16   code: $09   prefix: prAddress  modRM:"/r"')
    .AddForm('args:  m_32, gr_32   code: $09   prefix:      modRM:"/r"')
    .AddForm('args:  gr_8,   m_8   code: $0A   prefix:      modRM:"/r"')
    .AddForm('args: gr_16,  m_16   code: $0B   prefix: prAddress  modRM:"/r"')
    .AddForm('args: gr_32,  m_32   code: $0B   prefix:      modRM:"/r"');
  Mnemonics.GroupFor('xor')
    .AddForm('args:   al,    c_8   code: $34   prefix:      modRM:""')
    .AddForm('args:   ax,   c_16   code: $35   prefix: prAddress  modRM:""')
    .AddForm('args:  eax,   c_32   code: $35   prefix:      modRM:""')
    .AddForm('args:  gr_8,   c_8   code: $80   prefix:      modRM:"/6"')
    .AddForm('args: gr_16,  c_16   code: $81   prefix: prAddress  modRM:"/6"')
    .AddForm('args: gr_32,  c_32   code: $81   prefix:      modRM:"/6"')
    .AddForm('args:   m_8,   c_8   code: $80   prefix:      modRM:"/6"')
    .AddForm('args:  m_16,  c_16   code: $81   prefix: prAddress  modRM:"/6"')
    .AddForm('args:  m_32,  c_32   code: $81   prefix:      modRM:"/6"')
    .AddForm('args: gr_16,   c_8   code: $83   prefix: prAddress  modRM:"/6"')
    .AddForm('args: gr_32,   c_8   code: $83   prefix:      modRM:"/6"')
    .AddForm('args:  m_16,   c_8   code: $83   prefix: prAddress  modRM:"/6"')
    .AddForm('args:  m_32,   c_8   code: $83   prefix:      modRM:"/6"')
    .AddForm('args:  gr_8,  gr_8   code: $30   prefix:      modRM:"/r"')
    .AddForm('args: gr_16, gr_16   code: $31   prefix: prAddress  modRM:"/r"')
    .AddForm('args: gr_32, gr_32   code: $31   prefix:      modRM:"/r"')
    .AddForm('args:   m_8,  gr_8   code: $30   prefix:      modRM:"/r"')
    .AddForm('args:  m_16, gr_16   code: $31   prefix: prAddress  modRM:"/r"')
    .AddForm('args:  m_32, gr_32   code: $31   prefix:      modRM:"/r"')
    .AddForm('args:  gr_8,   m_8   code: $32   prefix:      modRM:"/r"')
    .AddForm('args: gr_16,  m_16   code: $33   prefix: prAddress  modRM:"/r"')
    .AddForm('args: gr_32,  m_32   code: $33   prefix:      modRM:"/r"');
  Mnemonics.GroupFor('shl.1')
    .AddForm('args:   gr_8   code: $D0   prefix:      modRM:"/4"')
    .AddForm('args:    m_8   code: $D0   prefix:      modRM:"/4"')
    .AddForm('args:  gr_16   code: $D1   prefix: prAddress  modRM:"/4"')
    .AddForm('args:   m_16   code: $D1   prefix: prAddress  modRM:"/4"')
    .AddForm('args:  gr_32   code: $D1   prefix:      modRM:"/4"')
    .AddForm('args:   m_32   code: $D1   prefix:      modRM:"/4"');
  Mnemonics.GroupFor('shl.c8')
    .AddForm('args:   gr_8, c_8   code: $C0   prefix:      modRM:"/4"')
    .AddForm('args:    m_8, c_8    code: $C0   prefix:      modRM:"/4"')
    .AddForm('args:  gr_16, c_8    code: $C1   prefix: prAddress  modRM:"/4"')
    .AddForm('args:   m_16, c_8    code: $C1   prefix: prAddress  modRM:"/4"')
    .AddForm('args:  gr_32, c_8    code: $C1   prefix:      modRM:"/4"')
    .AddForm('args:   m_32, c_8    code: $C1   prefix:      modRM:"/4"');
  Mnemonics.GroupFor('shl.cl')
    .AddForm('args:   gr_8   code: $D2   prefix:      modRM:"/4"')
    .AddForm('args:    m_8   code: $D2   prefix:      modRM:"/4"')
    .AddForm('args:  gr_16   code: $D3   prefix: prAddress  modRM:"/4"')
    .AddForm('args:   m_16   code: $D3   prefix: prAddress  modRM:"/4"')
    .AddForm('args:  gr_32   code: $D3   prefix:      modRM:"/4"')
    .AddForm('args:   m_32   code: $D3   prefix:      modRM:"/4"');
  Mnemonics.GroupFor('shr.1')
    .AddForm('args:   gr_8   code: $D0   prefix:      modRM:"/5"')
    .AddForm('args:    m_8   code: $D0   prefix:      modRM:"/5"')
    .AddForm('args:  gr_16   code: $D1   prefix: prAddress  modRM:"/5"')
    .AddForm('args:   m_16   code: $D1   prefix: prAddress  modRM:"/5"')
    .AddForm('args:  gr_32   code: $D1   prefix:      modRM:"/5"')
    .AddForm('args:   m_32   code: $D1   prefix:      modRM:"/5"');
  Mnemonics.GroupFor('shr.c8')
    .AddForm('args:   gr_8, c_8    code: $C0   prefix:      modRM:"/5"')
    .AddForm('args:    m_8, c_8    code: $C0   prefix:      modRM:"/5"')
    .AddForm('args:  gr_16, c_8    code: $C1   prefix: prAddress  modRM:"/5"')
    .AddForm('args:   m_16, c_8    code: $C1   prefix: prAddress  modRM:"/5"')
    .AddForm('args:  gr_32, c_8    code: $C1   prefix:      modRM:"/5"')
    .AddForm('args:   m_32, c_8    code: $C1   prefix:      modRM:"/5"');
  Mnemonics.GroupFor('shr.cl')
    .AddForm('args:   gr_8   code: $D2   prefix:      modRM:"/5"')
    .AddForm('args:    m_8   code: $D2   prefix:      modRM:"/5"')
    .AddForm('args:  gr_16   code: $D3   prefix: prAddress  modRM:"/5"')
    .AddForm('args:   m_16   code: $D3   prefix: prAddress  modRM:"/5"')
    .AddForm('args:  gr_32   code: $D3   prefix:      modRM:"/5"')
    .AddForm('args:   m_32   code: $D3   prefix:      modRM:"/5"');
  Mnemonics.GroupFor('f.load.f')
    .AddForm('args:   m_32   code: $D9     modRM:"/0"')
    .AddForm('args:   m_64   code: $DD     modRM:"/0"')
    .AddForm('args:   m_80   code: $DB     modRM:"/5"')
    .AddForm('args:   st     code: $D9C0   modRM:"/+"');
  Mnemonics.GroupFor('f.load.i')
    .AddForm('args:   m_16   code: $DF     modRM:"/0"')
    .AddForm('args:   m_32   code: $DB     modRM:"/0"')
    .AddForm('args:   m_64   code: $DF     modRM:"/5"');
  Mnemonics.GroupFor('f.load.1')
    .AddForm('code: $D9E8');
  Mnemonics.GroupFor('f.load.0')
    .AddForm('code: $D9EE');
  Mnemonics.GroupFor('f.load.pi')
    .AddForm('code: $D9EB');
  Mnemonics.GroupFor('f.load.log2e')
    .AddForm('code: $D9EA');
  Mnemonics.GroupFor('f.load.loge2')
    .AddForm('code: $D9ED');
  Mnemonics.GroupFor('f.load.log210')
    .AddForm('code: $D9E9');
  Mnemonics.GroupFor('f.load.log102')
    .AddForm('code: $D9EC');
  Mnemonics.GroupFor('f.store.f')
    .AddForm('args:   m_32   code: $D9      modRM:"/2"')
    .AddForm('args:   m_64   code: $DD      modRM:"/2"')
    .AddForm('args:   st     code: $DDD0    modRM:"/+"');
  Mnemonics.GroupFor('f.store.f.pop')
    .AddForm('args:   m_32   code: $D9      modRM:"/3"')
    .AddForm('args:   m_64   code: $DD      modRM:"/3"')
    .AddForm('args:   m_80   code: $DB      modRM:"/7"')
    .AddForm('args:   st     code: $DDD8    modRM:"/+"');
  Mnemonics.GroupFor('f.store.i')
    .AddForm('args:   m_16   code: $DF      modRM:"/2"')
    .AddForm('args:   m_32   code: $DB      modRM:"/2"');
  Mnemonics.GroupFor('f.store.i.pop')
    .AddForm('args:   m_16   code: $DF      modRM:"/3"')
    .AddForm('args:   m_32   code: $DB      modRM:"/3"')
    .AddForm('args:   m_64   code: $DF      modRM:"/7"');
  Mnemonics.GroupFor('f.store.sw')
    .AddForm('args:        code: $DFE0      modRM:""')
    .AddForm('args: m_16   code: $DD        modRM:"/7"');
  Mnemonics.GroupFor('f.mul.f')
    .AddForm('args:   m_32     code: $D8     modRM:"/1"')
    .AddForm('args:   m_64     code: $DC     modRM:"/1"')
    .AddForm('args:   st0, st  code: $D8C8   modRM:"/+"')
    .AddForm('args:   st , st0 code: $DCC8   modRM:"/+"');
  Mnemonics.GroupFor('f.mul.f.pop')
    .AddForm('args:   st , st0 code: $DEC8   modRM:"/+"');
  Mnemonics.GroupFor('f.mul.i')
    .AddForm('args:   m_16     code: $DE     modRM:"/1"')
    .AddForm('args:   m_32     code: $DA     modRM:"/1"');
  Mnemonics.GroupFor('f.div.f')
    .AddForm('args:   m_32     code: $D8     modRM:"/6"')
    .AddForm('args:   m_64     code: $DC     modRM:"/6"')
    .AddForm('args:   st0, st  code: $D8F0   modRM:"/+"')
    .AddForm('args:   st , st0 code: $DCF8   modRM:"/+"');
  Mnemonics.GroupFor('f.div.f.pop')
    .AddForm('args:   st , st0 code: $DEF8   modRM:"/+"');
  Mnemonics.GroupFor('f.div.i')
    .AddForm('args:   m_16     code: $DE     modRM:"/6"')
    .AddForm('args:   m_32     code: $DA     modRM:"/6"');
  Mnemonics.GroupFor('f.add.f')
    .AddForm('args:   m_32     code: $D8     modRM:"/0"')
    .AddForm('args:   m_64     code: $DC     modRM:"/0"')
    .AddForm('args:   st0, st  code: $D8C0   modRM:"/+"')
    .AddForm('args:   st , st0 code: $DCC0   modRM:"/+"');
  Mnemonics.GroupFor('f.add.f.pop')
    .AddForm('args:   st , st0 code: $DEC0   modRM:"/+"');
  Mnemonics.GroupFor('f.add.i')
    .AddForm('args:   m_16     code: $DE     modRM:"/0"')
    .AddForm('args:   m_32     code: $DA     modRM:"/0"');
  Mnemonics.GroupFor('f.sub.f')
    .AddForm('args:   m_32     code: $D8     modRM:"/4"')
    .AddForm('args:   m_64     code: $DC     modRM:"/4"')
    .AddForm('args:   st0, st  code: $D8E0   modRM:"/+"')
    .AddForm('args:   st , st0 code: $DCE8   modRM:"/+"');
  Mnemonics.GroupFor('f.sub.f.pop')
    .AddForm('args:   st , st0 code: $DEE8   modRM:"/+"');
  Mnemonics.GroupFor('f.sub.i')
    .AddForm('args:   m_16     code: $DE     modRM:"/4"')
    .AddForm('args:   m_32     code: $DA     modRM:"/4"');
  Mnemonics.GroupFor('f.xch')
    .AddForm('args: st  code: $D9C8  modRM:""');
  Mnemonics.GroupFor('f.cmp.f')
    .AddForm('args: m_32     code: $D8    modRM:"/2"')
    .AddForm('args: m_64     code: $DC    modRM:"/2"')
    .AddForm('args: st       code: $D8D0  modRM:"/+"');
  Mnemonics.GroupFor('f.cmp.f.pop')
    .AddForm('args: m_32     code: $D8    modRM:"/3"')
    .AddForm('args: m_64     code: $DC    modRM:"/3"')
    .AddForm('args: st       code: $D8D8  modRM:"/+"');
  Mnemonics.GroupFor('f.cmp.i')
    .AddForm('args: m_16     code: $DE    modRM:"/2"')
    .AddForm('args: m_32     code: $DA    modRM:"/2"');
  Mnemonics.GroupFor('f.cmp.i.pop')
    .AddForm('args: m_16     code: $DE    modRM:"/3"')
    .AddForm('args: m_32     code: $DA    modRM:"/3"');
  Mnemonics.GroupFor('f.cmp.f.pop.pop')
    .AddForm('args:          code: $DED9  modRM:""');
  Mnemonics.GroupFor('f.wait')
    .AddForm('code: $9B');
  Mnemonics.GroupFor('f.init')
    .AddForm('code: $DBE3');
  Mnemonics.GroupFor('f.free')
    .AddForm('args: st  code: $DDC0  morRm:"/+"');
end.
