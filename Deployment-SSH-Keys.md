# About SSH Deploment Keys

We use SSH deployment keys, instead of passwords, to authenticate and securely transfer the website files from Travis back to GitHub, or to a production web server. There are a couple of advantages of this over personal access tokens (PAT).

1. The public deployment key is associated with a repo, not a person.
2. The (encrypted) private keys are actually stored *in* the main code repository. So you won't lose them.

# Generating Deployment Keys

You need to generate a separate key pair for each deployment (staging and production). Follow this [GitHub guide to SSH key pairs](https://help.github.com/articles/generating-a-new-ssh-key-and-adding-it-to-the-ssh-agent/) to make a new key pair on your system. Don't follow the section on adding to your ssh-agent -- these keys are not for your computer.

The public part of the key (usually ends `.pub`) is safe to share. Be really careful with the private part, never let anyone see this part! If it accidentally ends up in the repo then revoke access and create a new pair.

[GitHub on deploy keys](https://developer.github.com/v3/guides/managing-deploy-keys/#deploy-keys)

# Adding to your repo

[Travis encrypt file](https://github.com/alrra/travis-scripts/blob/master/doc/github-deploy-keys.md)