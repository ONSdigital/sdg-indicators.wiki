Feature Branches implements a microservices architecture with each service serving a specific purpose:

| Name | Language/framework | Purpose |
|---|---|---|
| github.webhook | NodeJS | Exposes a webhook for Github to send push updates |
| github.webhook.authorisation | NodeJS | Authorise webhook requests |
| github.webhook.response | Go | Respond to webhook requests from Github |
| app.reverseproxy | NGINX | Reverse proxy |
| server | Apache httpd | Expose the built branches to the web |
| app.settings | Go | Get settings |
| deployqueue | RabbitMQ | Message queue where update requests are stored |
| deploy.queue.send | Python | Send new update requests to deploy queue |
| deploy.queue.respond | Python | Consume deploy queue requests |
| deploy.execute | Go | Fully update a branch |
| repo.update | Python | Perform a git pull on a repository |
| site.buildbranch | Python/Ruby | Build a site branch |
| data.buildbranch| Python | Build a data branch |
| site.a11yreport | Python | Generates accessibility report |
| data.buildpreview | Python/Ruby | Generates data preview site |
| slack | NodeJS | Post a message to Slack |