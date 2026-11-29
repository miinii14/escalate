FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build

WORKDIR /source

COPY Directory.Build.props .
COPY src/Escalate.Api/Escalate.Api.csproj src/Escalate.Api/
COPY src/Escalate.Application/Escalate.Application.csproj src/Escalate.Application/
COPY src/Escalate.Domain/Escalate.Domain.csproj src/Escalate.Domain/
COPY src/Escalate.Infrastructure/Escalate.Infrastructure.csproj src/Escalate.Infrastructure/

RUN dotnet restore src/Escalate.Api/Escalate.Api.csproj

COPY src/ src/

RUN dotnet publish src/Escalate.Api/Escalate.Api.csproj -c Release -o /app/publish

FROM mcr.microsoft.com/dotnet/aspnet:10.0 AS runtime
WORKDIR /api
COPY --from=build /app/publish .
EXPOSE 8080
USER app

ENTRYPOINT ["dotnet", "Escalate.Api.dll"]

