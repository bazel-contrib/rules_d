"""Analysis test for `--macos_minimum_os`."""

load("@bazel_skylib//lib:unittest.bzl", "analysistest", "asserts")

def _macos_minimum_os_test_impl(ctx):
    env = analysistest.begin(ctx)
    actions = [a for a in analysistest.target_actions(env) if a.mnemonic == "Dcompile"]
    asserts.equals(env, 1, len(actions))
    asserts.equals(env, "12.0", actions[0].env.get("MACOSX_DEPLOYMENT_TARGET"))
    return analysistest.end(env)

macos_minimum_os_test = analysistest.make(
    _macos_minimum_os_test_impl,
    config_settings = {"//command_line_option:macos_minimum_os": "12.0"},
)
