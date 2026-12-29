module string_srcs;

import std.string : strip;

enum greeting = import("greeting.txt");

unittest
{
    assert(greeting.strip == "hello from a file");
}
