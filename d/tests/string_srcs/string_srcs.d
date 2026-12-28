module string_srcs;

enum greeting = import("greeting.txt");

unittest
{
    assert(greeting == "hello from a file");
}
