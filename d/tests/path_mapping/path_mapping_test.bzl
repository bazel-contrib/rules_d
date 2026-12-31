"""Analysis tests for the path mapping of D compile actions."""

load("@bazel_skylib//lib:unittest.bzl", "analysistest", "asserts")

def _output_directories(values):
    """Returns the directories below bazel-out that the values name."""
    return {
        part.split("/")[0]: None
        for value in values
        for part in value.split("bazel-out/")[1:]
    }.keys()

def _compile_action(env):
    actions = [a for a in analysistest.target_actions(env) if a.mnemonic == "Dcompile"]
    asserts.equals(env, 1, len(actions))
    return actions[0]

def _mapped_test_impl(ctx):
    env = analysistest.begin(ctx)
    action = _compile_action(env)
    asserts.equals(env, ["cfg"], _output_directories(action.argv))
    asserts.equals(env, [], _output_directories(action.env.values()))
    return analysistest.end(env)

def _unmapped_test_impl(ctx):
    env = analysistest.begin(ctx)
    action = _compile_action(env)
    asserts.false(env, "cfg" in _output_directories(action.argv))
    return analysistest.end(env)

mapped_test = analysistest.make(_mapped_test_impl)

unmapped_test = analysistest.make(_unmapped_test_impl)
