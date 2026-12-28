FROM --platform=$BUILDPLATFORM mcr.microsoft.com/dotnet/sdk:10.0@sha256:20ea3ff66cb468380b277c332b64cf816a385e44179a11f43fbd9385de4b0f60 AS build-env
WORKDIR /App

COPY . ./
ARG TARGETARCH
ARG GLOVEBOX_COMMIT=unknown
ARG GLOVEBOX_BUILD_DATE=unknown
RUN dotnet restore -a $TARGETARCH
RUN dotnet publish -a $TARGETARCH -c Release -o out -p:GloveboxBuildCommit="$GLOVEBOX_COMMIT" -p:GloveboxBuildDate="$GLOVEBOX_BUILD_DATE"

FROM mcr.microsoft.com/dotnet/aspnet:10.0@sha256:482bca7e7729e4a3231f67968b91a9ae167943e8d9f1c9b3e8f4ec0216c3afeb
WORKDIR /App
COPY --from=build-env /App/out .
EXPOSE 8080
CMD ["./CarCareTracker"]
