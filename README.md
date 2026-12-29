## :hatching_chick: jinaki

[![CI](https://github.com/hico-horiuchi/jinaki/actions/workflows/ci.yaml/badge.svg)](https://github.com/hico-horiuchi/jinaki/actions/workflows/ci.yaml)

地鳴: esa.io daily report notificator for Slack

### Screenshot

![slack_screenshot.jpg](https://raw.githubusercontent.com/hico-horiuchi/jinaki/master/slack_screenshot.jpg)

### How to use

See [dev/esa/webhooks/generic](https://docs.esa.io/posts/37) and [dev/esa/api/v1](https://docs.esa.io/posts/102)

![esa_webhook_setting.jpg](https://raw.githubusercontent.com/hico-horiuchi/jinaki/master/esa_webhook_setting.jpg)

#### Configure an esa Personal Access Token v2

Create a [PAT v2](https://docs.esa.io/posts/553) for the team named in `ESA_CURRENT_TEAM`. Check the team's approval requirements and choose the [scopes](https://docs.esa.io/posts/555) for the features you run.

| Feature | Required scopes |
| --- | --- |
| Share daily reports and notify Slack | `read:post`, `write:sharing` |
| Remove expired public links (`jinaki:gc`) | `read:post`, `delete:sharing` |
| Comment on the previous report (`jinaki:wakatime`) | `read:post`, `read:comment`, `write:comment` |

When migrating, replace the value of `ESA_ACCESS_TOKEN` in the deployment secrets for the web process and scheduled tasks. Leave `ESA_SECRET_TOKEN` unchanged. It verifies incoming webhooks. Restart the processes with the new token and confirm the enabled features work before revoking the old token.

### References

- [OpenMoji](https://openmoji.org/)
