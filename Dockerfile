FROM mcr.microsoft.com/dotnet/sdk:9.0
WORKDIR /app

# Pass the env var from your local shell into the container at build time
ARG MY_TEST_VAR
ENV MY_TEST_VAR=${MY_TEST_VAR}

COPY . .
RUN dotnet build HelloWorld.csproj -c Release
CMD ["dotnet", "run", "--project", "HelloWorld.csproj", "--no-build", "-c", "Release"]