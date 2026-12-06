# makes winners-edx.json (EDX wave 14): XDMScript's stdcall call helpers 0x7059A8 / 0x7059F0, natural source unchanged
# (units/GB007059A8_X1.pas, units/GB007059F0_X1.pas), with round 220's accepted RotateLeft unit (GB006BCEBC_P2, sha256
# b8676d92...) as the compile-order context companion of the first item (the carrier compiles it first, as the native
# image/compile order did: RotateLeft 0x6BCEBC is the last BASM routine before XDMScript; see findings.md).
import json, os, hashlib
H = os.path.dirname(os.path.abspath(__file__))
REPO = os.environ.get('REPO', 'C:/cossacks-deep')
def txt(p, sha):
    raw = open(p, 'rb').read(); assert hashlib.sha256(raw).hexdigest().startswith(sha), p
    return raw.decode('latin-1').replace('\r\n', '\n')
rol = txt(REPO + '/decomp/recovered/pascal-game-template-bodies-220-20261123/GB006BCEBC_P2.pas', 'b8676d92d64e0ac8')
a8 = dict(va=0x7059A8, key='007059A8', size=47, name='XDMScript.sub_007059A8', unit='GB007059A8_X1',
          text=txt(H + '/units/GB007059A8_X1.pas', '96db593ce89ff4a1'), symbol='GB007059A8_X1.CallArgs',
          keep='@CallArgs', toolchain='delphi70', binds={}, extra={'GB006BCEBC_P2': rol},
          note='EDX wave 14: natural source; native allocation from the compile-order BASM state (RotateLeft first)')
f0 = dict(va=0x7059F0, key='007059F0', size=49, name='XDMScript.sub_007059F0', unit='GB007059F0_X1',
          text=txt(H + '/units/GB007059F0_X1.pas', '3e652519748c2149'), symbol='GB007059F0_X1.CallArgs0',
          keep='@CallArgs0', toolchain='delphi70', binds={},
          note='EDX wave 14: natural source; native allocation from the compile-order BASM state (RotateLeft first)')
json.dump([a8, f0], open(os.path.join(H, 'winners-edx.json'), 'w', newline='\n'), indent=1)
print('ok')
