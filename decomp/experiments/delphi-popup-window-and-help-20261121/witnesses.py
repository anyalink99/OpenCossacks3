"""Verify typed popup windows, help contents and the nested shortcut call."""
from address_link import resource_string_identity
from runtime_slots import call, slot


def recover(v, helper, batch, nested, exp, manifest, index, ledger, compiled, native, entries, text, idr, selection, known):
    require=helper.require
    mapped,_=helper.symbols(entries)
    names={r['symbol']:r['address'] for r in entries if mapped[r['segment'],r['symbol'].casefold()]=={r['address']}}
    images=(compiled,native)
    previous=v.load('_paired_retained_popup_operands',exp/'delphi-editor-marks-and-socket-lists-20261121/witnesses.py')
    retained=v.load('_paired_popup_objects',exp/'official-vcl-142/object_globals.py')
    bindings,reports=retained.pin(compiled,native,names,index,v.s)
    for row in reports:
        if row['symbol'] not in ('Forms.Application','Forms.Screen'):
            continue
        ca,=row['compiled_cells']
        na,=row['native_cells']
        require(bindings[ca]==na,'Different retained menu application reference')
        known[ca][na].append(dict(row,width=4))

    def code(label):
        a,=mapped[1,label.casefold()]
        return a

    def native_code(label):
        b,=idr[label.casefold()]
        return b

    for cls, ca, va in (('TControlCanvas',0x431D74,0x4865E4),
                        ('TStringList',0x411CD4,0x4229D8),
                        ('EHelpSystemException',0x424E08,0x43B124)):
        vmts=tuple(slot(im,addr) for im,addr in zip(images,(ca,va)))
        left,right=(previous.class_chain(v,im,at) for im,at in zip(images,vmts))
        require(left==right and left[0][0]==cls and vmts==(ca+76,va+76),
                'Different paired VCL class '+cls)
        known[ca][va].append(dict(kind='paired_popup_class_reference',symbol=cls,width=4,receiver_chain=left))

    sources=v.D/'recovered/pascal-fast-vcl-129'
    help_source=(sources/'HelpIntfs.pas').read_text(encoding='latin1')
    ca,va=0x425050,0x43B36C
    h,=mapped[2,'sysinit.hinstance']
    cr,nr=[resource_string_identity(im,addr) for im,addr in zip(images,(ca,va))]
    require(cr and nr and cr[0]==h and nr[0]==0x8FD668 and cr[1]==nr[1]
            and 'raise EHelpSystemException.CreateRes(@hNoTableOfContents)' in help_source
            and repr(cr[1][0]) in help_source,'Different table-of-contents resourcestring')
    known[ca][va].append(dict(kind='paired_help_contents_resource',symbol='hNoTableOfContents',width=1,texts=cr[1]))

    menus=(sources/'Menus.pas').read_text(encoding='latin1')
    require(all(s in menus for s in ('ShortCutItems: TMenuItemStack;','ShortCutItems.ClearItem(Self);',
                                    'ShortCutItems := TMenuItemStack.Create;','ShortCutItems.Free;')),
            'Different shortcut stack lifecycle')
    c,=mapped[2,'menus.shortcutitems']
    n=0x900064
    links=[]
    for root,shift,child in (('Menus.TMenuItem.Destroy',14,'Menus.TMenuItemStack.ClearItem'),
                            ('Menus.Finalization',26,'System.TObject.Free')):
        p,q=code(root),native_code(root)
        a,b=code(child),native_code(child)
        require(all(v.image_bytes(im,x+shift-1,1)==b'\xa1' and slot(im,x+shift)==cell
                    and call(im,x+shift+4)==target
                    for im,x,cell,target in zip(images,(p,q),(c,n),(a,b))),
                'Different shortcut stack lifecycle call')
        links.append((p,q,shift,a,b))
    known[c][n].append(dict(kind='paired_initialized_menu_shortcut_stack',symbol='Menus.ShortCutItems',width=4,sites=links))
    parent='Menus.TMenu.IsShortCut'
    pc,pn=code(parent),native_code(parent)
    ca,va=code('Menus.DoClick'),0x484A28
    require('function DoClick(var Item: TMenuItem; Level: Integer): TClickResult;' in menus
            and 'ClickResult := DoClick(ShortCutItem, 0);' in menus
            and all(call(im,start+178)==callee for im,start,callee in zip(images,(pc,pn),(ca,va))),
            'Different native nested shortcut receiver and stack argument ABI')
    require(pc-ca==pn-va and 200<=pn-va<=512,'Different lexical DoClick extent')
    previous.paired_fields(v,compiled,native,ca,va,pn-va)
    known[ca][va].append(dict(kind='exact_retained_nested_menu_callback',symbol='Menus.DoClick',width=4,parent=parent,operand=179))
    owners={}
    for q in selection['candidates']:
        label,va=q['symbol'],q['va']
        require(native_code(label)==va,'Different independently named popup body')
        ca=code(label)
        owners[va]=ca,dict(kind='paired_menu_and_help_MAP_owner',symbol=label,width=4)
        known[ca][va].append(owners[va][1])
    return owners
