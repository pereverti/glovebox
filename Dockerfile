FROM --platform=$BUILDPLATFORM mcr.microsoft.com/dotnet/sdk:11.0@sha256:d50f6bd1a60bcc7a16eb0ea542e5663a7ddba5308a35f106c53e5c4465873831 AS build-env
WORKDIR /App

COPY . ./
ARG TARGETARCH
ARG GLOVEBOX_COMMIT=unknown
ARG GLOVEBOX_BUILD_DATE=unknown
RUN dotnet restore -a $TARGETARCH
RUN dotnet publish -a $TARGETARCH -c Release -o out -p:GloveboxBuildCommit="$GLOVEBOX_COMMIT" -p:GloveboxBuildDate="$GLOVEBOX_BUILD_DATE"

FROM mcr.microsoft.com/dotnet/aspnet:11.0@sha256:7307feb1b08419ff3d001b9f0280fbc090f5ec31f8de3caddac5b460e9e284a9
WORKDIR /App
COPY --from=build-env /App/out .
EXPOSE 8080
CMD ["./CarCareTracker"]
