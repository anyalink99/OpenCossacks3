"""Retained TStrings class layout and the typed Indy Winsock loader slot."""
from address_link import relocation_types
from runtime_slots import slot

def recover(v,helper,exp,c,n,entries,slug):
    require=helper.require
    if slug=='pascal-fast-tnt-112':
        a,b=0x416FFC,0x4228A8
        scene=helper.source_check.vcl.scene
        witness=scene.class_cell(c,a,n,b)
        require(witness and relocation_types(c).get(a)==relocation_types(n).get(b)==3
                and witness['compiled_class']['name']==witness['native_class']['name']=='TStrings'
                and witness['compiled_class']['instance_size']==witness['native_class']['instance_size']==16,
                'Different typed TStrings class pointer')
        return {(a,b):dict(witness,width=4)}
    require(slug=='pascal-network-indy-20261115','Unexpected carrier')
    names={q['symbol']:q['address'] for q in entries}
    legacy=v.load('_independent_winsock_loader',exp/'fast-script-98ab/verify.py')
    prior,evidence=legacy.carrier_bindings(c,n,names)
    slots,storage=legacy.storage_bindings(c,n,names,prior)
    a,b=0x41EBCC,0x8FC3F4
    ca,va=slot(c,a),slot(n,b)
    table,=(row for row in storage if row['kind']=='Winsock_proc_table')
    expected=names['IdWinSock2.TransmitFile']
    source=(v.D/'recovered/pascal-network-indy-20261115/IdWinsock2.pas').read_text(encoding='latin1')
    require(ca==expected and slots.get(ca)==(va,'TransmitFile')
            and '(StubProc: @WS2Stub_TransmitFile; ProcVar: @@TransmitFile;' in source,
            'Different TransmitFile typed entry in Winsock resolver')
    return {(a,b):dict(kind='pinned_winsock_transmitfile_cell',symbol='IdWinSock2.TransmitFile',
                        compiled_slot=ca,native_slot=va,width=4,table_size=table['count'])}
