# dotnet9test

Proof of concept: running a .NET 9 app in Docker while sourcing a local environment variable from the host machine.

## What it does

- Runs a simple C# console app inside a Docker container
- Reads `MY_TEST_VAR` from your local shell environment (Note uses bash_profile from mac will need to change that accordingly) and passes it into the container via `ARG`/`ENV`
- Prints "Hello, World!" and the value of that environment variable

## Setup

Add the env var to your `~/.bash_profile` if you haven't already:

```bash
echo 'export MY_TEST_VAR="hello_from_mac"' >> ~/.bash_profile
source ~/.bash_profile
```

## Build & Run

```bash
docker build --build-arg MY_TEST_VAR -t dotnet9-hello .
docker run --rm dotnet9-hello
```

Expected output:

```
Hello, World!
MY_TEST_VAR = hello_from_mac
```
