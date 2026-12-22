# DotNet

Dotnet starter

## Setup

### SSH

```shell
ssh-keygen -t ed25519 -C "your_email@example.com"
cat /root/.ssh/id_ed25519.pub 
```

Copy the printed public key and add it to GitHub under **Settings > SSH and GPG keys > New SSH key**.

## Hello word

```shell
dotnet new console -n HelloWorld

cd HelloWorld

dotnet build
dotnet run
```
