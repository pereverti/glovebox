FROM --platform=$BUILDPLATFORM mcr.microsoft.com/dotnet/sdk:11.0@sha256:2a660309f71c98a08ed4f643fa97af262918c1ceb692121c05b08ad9b5e36e01 AS build-env
WORKDIR /App

COPY . ./
ARG TARGETARCH
ARG GLOVEBOX_COMMIT=unknown
ARG GLOVEBOX_BUILD_DATE=unknown
RUN dotnet restore -a $TARGETARCH
RUN dotnet publish -a $TARGETARCH -c Release -o out -p:GloveboxBuildCommit="$GLOVEBOX_COMMIT" -p:GloveboxBuildDate="$GLOVEBOX_BUILD_DATE"

FROM mcr.microsoft.com/dotnet/aspnet:11.0@sha256:5cc5fe85eb117efd296c76547c44d24ff2aea1e90000a881f0a1c15748efda60
WORKDIR /App
COPY --from=build-env /App/out .
EXPOSE 8080
CMD ["./CarCareTracker"]
