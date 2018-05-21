# About SSH Deploment Keys

We use [SSH keys](https://help.ubuntu.com/community/SSH/OpenSSH/Keys), instead of passwords, to authenticate and securely transfer the website files from Travis back to GitHub, or to a production web server. There are a couple of advantages of this over personal access tokens (PAT).

1. The public deployment key is associated with a repo, not a person.
2. The (encrypted) private keys are actually stored in the main code repository. So you won't lose them.

If you have not enabled Travis for your repository yet please see the guide first: [[How to set up Travis]].

# Setting up SSH deployment Keys

## Generating a key pair

You need to generate a separate key pair for each deployment (staging and production). Follow this [GitHub guide to SSH key pairs](https://help.github.com/articles/generating-a-new-ssh-key-and-adding-it-to-the-ssh-agent/) to make a new key pair on your system. Don't follow the section on adding to your ssh-agent — these keys are not for your computer.

First change to the `scripts/deploy` directory:

```sh
cd scripts/deploy
```

If you run

```sh
ssh-keygen -t rsa -b 4096 -C "your_email@example.com"
```

The only step where you should not accept the default is the file name. For our staging site we call it `deploy_key_ds`:
```
Enter a file in which to save the key (/c/Users/you/.ssh/id_rsa):deploy_key_ds
```

you will then end up with a public key call file called `deploy_key_ds.pub` and a private key file called `deploy_key_ds`. Be **very** careful with the private key! If it accidentally ends up in the repo then revoke access and create a new pair.

## Adding the public key to the target

We place the **public** part of the key (`deploy_key_ds.pub` above) into the target repository. If this is another GitHub repository then follow this guide from [GitHub on deploy keys](https://developer.github.com/v3/guides/managing-deploy-keys/#deploy-keys).

If you're deploying to a web server then you would add this key to your `authorized_keys` file. We recommend you discuss this with your system administrator. Digital Ocean a [guide on SSH keys](https://www.digitalocean.com/community/tutorials/how-to-set-up-ssh-keys--2) that may be of use.

## Adding the private key to your repo

You need to add the private half of the key pair into your repository. **CAUTION: You must encrypt it first**. If you add the unencrypted private key into the repo then you must immediately revoke the public key and never use this pair again.

The procedure we use is nearly exactly the same as in this GitHub guide to [Travis encrypt file](https://github.com/alrra/travis-scripts/blob/master/doc/github-deploy-keys.md). However, because we have staging and deployment keys we have one extra step:

1. Generate key pair for staging called `deploy_key_ds`
2. Generate key pair for prod called `deploy_key` (optional)
3. Tar them together:

```sh
tar cvf keys.tar deploy_key deploy_key_ds
```

It's quite a good idea to delete the private keys now. Nothing good can come from them.

```sh
rm deploy_key deploy_key_ds
```

We will add this single file to Travis. Now we go back to the guide [Travis encrypt file](https://github.com/alrra/travis-scripts/blob/master/doc/github-deploy-keys.md) and instead of the key we encrypt the tar file

**Note: This procedure doesn't currently work from Windows. Use Linux or a Mac**

The main steps in the guide are:

1. Install the travis gem (requires Ruby) `gem install travis`
2. Login to GitHub `travis login`
3. Encrypt the keys: `travis encrypt-file keys.tar`

This will paste a line of code to your screen that looks like: 

```
openssl aes-256-cbc -K $encrypted_XXXXXXXXXXXX_key -iv $encrypted_XXXXXXXXXXXX_iv -in keys.enc -out keys.tar -d
```

Note down the names of the `_key` and `_iv` variables and replace the versions in [scripts/deploy/deploy_staging.sh](https://github.com/datasciencecampus/sdg-indicators/blob/develop/scripts/deploy/deploy_staging.sh), and [scripts/deploy/deploy.sh](https://github.com/datasciencecampus/sdg-indicators/blob/develop/scripts/deploy/deploy.sh) if you are also setting up production.