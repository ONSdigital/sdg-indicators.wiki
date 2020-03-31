# Login for troubleshooting

## Prerequisites

- Private key: To log in to the server, you'll need a private key file. Basically a `.pem` file containing important information to securely log you in to the server. If you need to obtain the key, contact [SustainableDevelopment](mailto:sustainabledevelopment@ons.gov.uk) with the reason you need the key.

- Putty: If you are using a Windows machine, you will need to install [PuTTY](https://www.putty.org/) - an SSH and telnet client.

**Note: you cannot log in to the server on an ONS network machine.**

## Log in to server

### On a Windows machine

**Note: if you have Git Bash or Powershell on your Windows machine, you can use the Mac/Linux instructions (below) to connect to the server instead.**

1. Use PuTTYgen to convert the PEM file to a PPK (PuTTY Private Key) file:

    a. Open PuTTYgen
    b. Click Load and load featbranch-key.pem
    c. Click Save private key and then Yes when asked "Are you sure you want to save this key without a passphrase to protect it?"
    d. Save the file as featbranch-key with extension .ppk

2. Use PuTTY to log in to the server:

    a. Open PuTTY

    b. Enter `ubuntu@ec2-34-243-0-114.eu-west-1.compute.amazonaws.com` as the host name
       
      ![](https://github.com/savvas-sdg/sdg-featbranch/blob/master/wiki-images/hostname.PNG)

    c. Click on the plus to expand the SSH section

    d. Click on Auth

    e. Load the .ppk file by clicking Browse and selecting the file you saved in part 1

      ![](https://github.com/savvas-sdg/sdg-featbranch/blob/master/wiki-images/ppk-file.PNG)

    f. Click Open to connect to the server

    g. If this is your first time connecting to the server, you will receive the following alert. Click Yes to continue
    
    ![](https://images.ctfassets.net/0lvk5dbamxpi/5thMXOD9Qi7Zkm9TPR7UOz/9af9b871900cdaceb0faa26921cd196d/Security_Alert_Dialog_about_unknown_server_host_key)


### On a Mac/Linux machine

To log in to the feature branch server using your `pem` file, you'll need to `ssh` into the server using the command below:

```bash
ssh -i "featbranch-key.pem" ubuntu@ec2-34-243-0-114.eu-west-1.compute.amazonaws.com
```

You'll need to be in the same directory as your `pem` file in order perform this action.

Once you login successfully, you'll see a screen like the one below:
![](https://i.imgur.com/DA77srU.png)

Now you can troubleshoot the server.

# Troubleshooting topics

All of these can be performed on the `featbranch2` directory so point to that before proceeding:

```bash
cd ~/featbranch2
```

## Check app runs normally

The FeatBranch app runs on microservices using Docker. To check that all run as normal, run this command:

```bash
sudo docker-compose ps
```

You'll see a screen like this:

![](https://i.imgur.com/oil7opU.png)

Check that the state of all services are "Up". If any of these are anything else, [restarting the services](#restarting-the-services) should  take them back up.

## Restarting the services

To restart all service run the following command:

```bash
sudo docker-compose restart
```

Wait for a few seconds and run `sudo docker-compose ps` to check that all services are back up and running.

## Restart entire server

To restart the server, first run

```bash
sudo reboot now
```

You will be kicked out since it has started restarting. After a few seconds log back in and restart the app again with `sudo docker-compose restart`. Check all services are up and running with `sudo docker-compose ps`

## Check the logs

To check the logs execute this command:

```bash
sudo docker-compose logs
```

To keep getting log updates use the `-f` flag:

```bash
sudo docker-compose logs -f
```

Press `Control` + `C` to exit.

If you'd like to see logs for a specific service (for example the service which builds a branch), include it in the command:

```bash
sudo docker-compose logs -f site.buildbranch
```

See [a list of all the services](feature-branch-services)