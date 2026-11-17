import tempfile
from pathlib import Path
from types import SimpleNamespace
import unittest
from observe import CompileObserver, inspect_image, observe


class ObserverTests(unittest.TestCase):
    def setUp(self):
        self.temp=tempfile.TemporaryDirectory();self.addCleanup(self.temp.cleanup)
        self.path=Path(self.temp.name);(self.path/'Probe.dpr').write_text('source')
        self.carrier=SimpleNamespace(__data__=b'fresh image')
        self.events=[]
        def compiler(project,settings):
            self.events.append('compile');return self.carrier
        self.owner=SimpleNamespace(compile_carrier=compiler)

    def test_one_call_same_object_and_observation_before_proof(self):
        with observe(self.owner,lambda *args:self.events.append('inspect'),lambda:'same') as hook:
            result=self.owner.compile_carrier(self.path,{})
            self.events.append('proof')
            self.assertIs(result,self.carrier);self.assertEqual(hook.calls,1)
        self.assertEqual(self.events,['compile','inspect','proof'])

    def test_second_compilation_refused(self):
        hook=CompileObserver(self.owner.compile_carrier,lambda *a:None,lambda:'same')
        hook(self.path,{})
        with self.assertRaisesRegex(ValueError,'Second compiler'):hook(self.path,{})

    def test_changed_input_refused(self):
        values=iter(('before','after'))
        hook=CompileObserver(self.owner.compile_carrier,lambda *a:None,lambda:next(values))
        with self.assertRaisesRegex(ValueError,'Inputs changed'):hook(self.path,{})

    def test_modified_carrier_refused(self):
        def change(pe,*args):pe.__data__=b'changed'
        hook=CompileObserver(self.owner.compile_carrier,change,lambda:'same')
        with self.assertRaisesRegex(ValueError,'carrier bytes'):hook(self.path,{})

    def test_modified_copied_source_refused(self):
        def change(*args):(self.path/'Probe.dpr').write_text('changed')
        hook=CompileObserver(self.owner.compile_carrier,change,lambda:'same')
        with self.assertRaisesRegex(ValueError,'Copied sources'):hook(self.path,{})

    def test_observation_survives_proof_failure_and_compiler_restored(self):
        original=self.owner.compile_carrier
        def record(*args):(self.path/'inspection.json').write_text('observed')
        with self.assertRaisesRegex(ValueError,'proof failed'):
            with observe(self.owner,record,lambda:'same'):
                self.owner.compile_carrier(self.path,{})
                raise ValueError('proof failed')
        self.assertTrue((self.path/'inspection.json').is_file())
        self.assertIs(self.owner.compile_carrier,original)

    def test_sizes_are_observed_not_assumed(self):
        memory=bytearray(600);vmt=128
        def put(at,value):memory[at:at+4]=value.to_bytes(4,'little')
        put(vmt-76,vmt);put(vmt-44,300);memory[300:306]=b'\x05Probe'
        read=lambda pe,at,size:bytes(memory[at:at+size])
        for size in (84,88):
            put(vmt-40,size)
            report=inspect_image(None,[{'class':'Probe'}],lambda *a:[vmt],read)
            self.assertEqual(report[0]['instance_size'],size)

    def test_ambiguous_class_and_bad_slot_refused(self):
        with self.assertRaisesRegex(ValueError,'Ambiguous'):
            inspect_image(None,[{'class':'Probe'}],lambda *a:[100,200],lambda *a:b'')
        memory=bytearray(600);vmt=128
        for at,val in [(vmt-76,vmt),(vmt-44,300)]:memory[at:at+4]=val.to_bytes(4,'little')
        memory[300:306]=b'\x05Probe'
        with self.assertRaisesRegex(ValueError,'virtual-slot'):
            inspect_image(None,[{'class':'Probe','virtual_offsets':[3]}],lambda *a:[vmt],
                          lambda pe,at,size:bytes(memory[at:at+size]))


if __name__=='__main__':unittest.main()
