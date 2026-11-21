"""Prove the separator style from the accepted toolbar update methods."""
from struct import pack


def separator(v,helper,c,native,mapped,installed,accepted,previous):
    source=(v.D/'recovered/pascal-vcl-142/ComCtrls.pas').read_text(encoding='latin1')
    helper.require('TToolButtonStyle = (tbsButton, tbsCheck, tbsDropDown, tbsSeparator, tbsDivider);' in source
                   and 'ButtonStyles: array[TToolButtonStyle] of Word = (TBSTYLE_BUTTON, TBSTYLE_CHECK,' in source
                   and 'TBSTYLE_DROPDOWN, TBSTYLE_SEP, TBSTYLE_SEP);' in source
                   and source.count('Button.fsStyle := ButtonStyles[tbsSeparator];')>=2
                   and 'tbButton.fsStyle = ButtonStyles[tbsSeparator]' in source,
                   'Different Delphi toolbar style type or lookup')
    anchors=[]
    cells=[]
    for symbol,va,off in (('ComCtrls.TToolBar.UpdateItem',0x45b468,354),
                          ('ComCtrls.TToolBar.UpdateItem2',0x45b654,365)):
        parent=installed[va]
        size=parent['size']
        ca,=mapped[1,symbol.casefold()]
        helper.require(accepted[va]['ranges']==[[va,va+size]] and parent['map_symbol']==symbol
                       and parent['baseline_sha256']==v.sha(v.image_bytes(native,va,size)),
                       'Different accepted toolbar style parent')
        a,b=previous.paired_fields(v,c,native,ca,va,size)[off]
        helper.require(a.kind==b.kind=='image_memory' and a.read_width==b.read_width==1 and off==a.offset==b.offset,
                       'Different byte read of the toolbar style')
        cells.append((a.target,b.target))
        anchors.append(dict(symbol=symbol,native_parent=va,operand=off,native_sha256=parent['baseline_sha256']))
    one,two=cells
    helper.require(one==two,'Toolbar methods refer to different style table entries')
    ca,va=one
    expected=pack('<5H',0,2,8,1,1)
    helper.require(ca-6 in mapped[2,'comctrls.buttonstyles'] and
                   v.image_bytes(c,ca-6,10)==v.image_bytes(native,va-6,10)==expected,
                   'Different exact five-element toolbar style table')
    return ca,va,dict(kind='paired_toolbar_separator_style',symbol='ButtonStyles[tbsSeparator]',width=2,
                       ordinal=3,values=expected.hex(),anchors=anchors)
