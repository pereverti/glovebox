FROM --platform=$BUILDPLATFORM mcr.microsoft.com/dotnet/sdk:10.0@sha256:75e4e163eab3277548a21815b44d3ac4aef3ecfd86150ab7543ba9074555dc2e AS build-env
WORKDIR /App

COPY . ./
ARG TARGETARCH
ARG GLOVEBOX_COMMIT=unknown
ARG GLOVEBOX_BUILD_DATE=unknown
RUN dotnet restore -a $TARGETARCH
RUN dotnet publish -a $TARGETARCH -c Release -o out -p:GloveboxBuildCommit="$GLOVEBOX_COMMIT" -p:GloveboxBuildDate="$GLOVEBOX_BUILD_DATE"

FROM mcr.microsoft.com/dotnet/aspnet:10.0@sha256:48d998547a4ababd526e52f9d11420393ca8671648025978813ec7f46feae8b4
WORKDIR /App
COPY --from=build-env /App/out .
EXPOSE 8080
CMD ["./CarCareTracker"]
