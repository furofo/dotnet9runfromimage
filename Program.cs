var myVar = Environment.GetEnvironmentVariable("MY_TEST_VAR") ?? "(not set)";

Console.WriteLine("Hello, World!");
Console.WriteLine($"MY_TEST_VAR = {myVar}");
