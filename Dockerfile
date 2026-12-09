FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build

WORKDIR /src

COPY GymSystem/GymSystem.PL.csproj GymSystem/
COPY GymSystem.BLL/GymSystem.BLL.csproj GymSystem.BLL/
COPY GymSystem.DAL/GymSystem.DAL.csproj GymSystem.DAL/

RUN dotnet restore GymSystem/GymSystem.PL.csproj

COPY . .

RUN dotnet publish GymSystem/GymSystem.PL.csproj -c Release -o /app/publish --no-restore

FROM mcr.microsoft.com/dotnet/aspnet:8.0 AS runtime

WORKDIR /app

COPY --from=build /app/publish .

ENV ASPNETCORE_HTTP_PORTS=8080

EXPOSE 8080
ENTRYPOINT ["dotnet", "GymSystem.PL.dll"]
