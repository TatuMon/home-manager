# Usage
You can start using this configuration using this command:
```bash
home-manager switch --impure --flake github:TatuMon/home-manager
```

# Secrets
For secrets handling, I use [agenix](https://github.com/ryantm/agenix), and store the encrypted
secrets in the `secrets` directory

> For the existing secrets to work, we need to have the private ssh key used to create the encrypted
> files. The path is defined in age.identityPaths, written at `age/default.nix`.

## Encrypting files
To create the encrypted files used by agenix, we can use the following command:
```bash
age -a -R <ssh-public-key-path> -o /path/to/secrets/<encrypted-file-name>.age <file-to-encrypt>
```

Example:
```bash
# From the root of this project
age -a -R ~/.ssh/tatumonage.pub -o secrets/gitpersonalidentity.age .gitconfig
```
