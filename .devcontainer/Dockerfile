FROM mcr.microsoft.com/dotnet/sdk:10.0

# Trust extra root CAs (e.g. a corporate TLS-inspecting proxy). Drop PEM *.crt files into .devcontainer/certs/.
# Must happen here, before dev container features (aws-cli, azure-cli, ...) download over HTTPS.
COPY certs/ /usr/local/share/ca-certificates/
RUN update-ca-certificates

# AWS CLI and Azure CLI ship their own CA bundles; point them at the system bundle instead.
ENV AWS_CA_BUNDLE=/etc/ssl/certs/ca-certificates.crt \
    REQUESTS_CA_BUNDLE=/etc/ssl/certs/ca-certificates.crt
