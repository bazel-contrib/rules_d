"""Analysis test for the runfiles of targets in `data`."""

load("@bazel_skylib//lib:unittest.bzl", "analysistest", "asserts")

def _data_runfiles_test_impl(ctx):
    env = analysistest.begin(ctx)
    target = analysistest.target_under_test(env)
    runfiles = [f.basename for f in target[DefaultInfo].default_runfiles.files.to_list()]
    asserts.true(env, "main.d" in runfiles, "the files of the data target are missing")
    asserts.true(env, "tool_data.txt" in runfiles, "the runfiles of the data target are missing")
    return analysistest.end(env)

data_runfiles_test = analysistest.make(_data_runfiles_test_impl)
