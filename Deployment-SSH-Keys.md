# About SSH Deploment Keys

We use [SSH keys](https://help.ubuntu.com/community/SSH/OpenSSH/Keys), instead of passwords, to authenticate and securely transfer the website files from Travis back to GitHub, or to a production web server. There are a couple of advantages of this over personal access tokens (PAT).

1. The public deployment key is associated with a repo, not a person.
2. The (encrypted) private keys are actually stored *in* the main code repository. So you won't lose them.

If you have not enabled Travis for your repository yet please see the guide first: [[How to set up Travis]].

# Setting up SSH deployment Keys

## Generating a key pair

You need to generate a separate key pair for each deployment (staging and production). Follow this [GitHub guide to SSH key pairs](https://help.github.com/articles/generating-a-new-ssh-key-and-adding-it-to-the-ssh-agent/) to make a new key pair on your system. Don't follow the section on adding to your ssh-agent — these keys are not for your computer.

If you run

```sh
ssh-keygen -t rsa -b 4096 -C "your_email@example.com"
```

The only step where you should not accept the default is the file name. You could do something like:
```sh
Enter a file in which to save the key (/c/Users/you/.ssh/id_rsa):staging_key
```

you will then end up with a public key call file called `staging_key.pub` and a private key file called `staging_key`. Be **very** careful with the private key! If it accidentally ends up in the repo then revoke access and create a new pair.

## Adding the public key to the target

We place the **public** part of the key (`stagin_key.pub` above) into the target repository. If this is another GitHub repository then follow this guide from [GitHub on deploy keys](https://developer.github.com/v3/guides/managing-deploy-keys/#deploy-keys).

If you're deploying to a web server then you would add this key to your `authorized_keys` file. We recommend you discuss this with your system administrator. Digital Ocean a [guide on SSH keys](https://www.digitalocean.com/community/tutorials/how-to-set-up-ssh-keys--2) that may be of use.

## Adding the private key to your repo

You need to add the private half of the key pair into your repository. **CAUTION: You must encrypt it first**. If you add the unencrypted private key into the repo then you must immediately revoke the public key and never use this pair again.

[Travis encrypt file](https://github.com/alrra/travis-scripts/blob/master/doc/github-deploy-keys.md)