FROM --platform=$BUILDPLATFORM mcr.microsoft.com/dotnet/sdk:10.0 AS build-env
WORKDIR /App

COPY . ./
ARG TARGETARCH
ARG GLOVEBOX_COMMIT=unknown
ARG GLOVEBOX_BUILD_DATE=unknown
RUN dotnet restore -a $TARGETARCH
RUN dotnet publish -a $TARGETARCH -c Release -o out -p:GloveboxBuildCommit="$GLOVEBOX_COMMIT" -p:GloveboxBuildDate="$GLOVEBOX_BUILD_DATE"

FROM mcr.microsoft.com/dotnet/aspnet:10.0
WORKDIR /App
COPY --from=build-env /App/out .
EXPOSE 8080
CMD ["./CarCareTracker"]
