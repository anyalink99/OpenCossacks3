"""Fresh actual-source behavior across owned resource and parameter fixtures."""
import resource_fixture,parameter_fixture


def run(out,cfg,compiler):
    resource=resource_fixture.run(out,cfg,compiler)
    parameters=parameter_fixture.run(out,cfg,compiler)
    return dict(checks=resource['checks']+parameters['checks'],resource=resource,parameters=parameters,
                scope='Eleven actual source bodies, owned borrowed buffers/graph, explicit parser/script/file/scene/list/converter models. No native engine owning lifetime, exception unwinding, real VFS/script/GPU/game or PE entry.')
