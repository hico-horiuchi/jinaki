## :hatching_chick: jinaki

[![CI](https://github.com/hico-horiuchi/jinaki/actions/workflows/ci.yaml/badge.svg)](https://github.com/hico-horiuchi/jinaki/actions/workflows/ci.yaml)

地鳴: esa.io daily report notificator for Slack

### Screenshot

![slack_screenshot.jpg](https://raw.githubusercontent.com/hico-horiuchi/jinaki/master/slack_screenshot.jpg)

### How to use

Create an esa access token, set the environment variables, and deploy jinaki.
Then add an esa webhook that points to it and schedule the Rake tasks.

#### Configure an esa Personal Access Token v2

Create a [PAT v2](https://docs.esa.io/posts/553) for the team named in `ESA_CURRENT_TEAM`.
Check the team's approval requirements and choose the [scopes](https://docs.esa.io/posts/555) for the features you run.

| Feature | Required scopes |
| --- | --- |
| Share daily reports and notify Slack | `read:post`, `write:sharing` |
| Remove expired public links (`jinaki:gc`) | `read:post`, `delete:sharing` |
| Comment on the previous report (`jinaki:wakatime`) | `read:post`, `read:comment`, `write:comment` |

When migrating, replace the value of `ESA_ACCESS_TOKEN` in the deployment secrets for the web process and scheduled tasks.
Leave `ESA_SECRET_TOKEN` unchanged.
It verifies incoming webhooks.
Restart the processes with the new token and confirm the enabled features work before revoking the old token.

#### Configure environment variables

Set the following variables for the web process and scheduled tasks.
In development, copy `.env.sample` to `.env` and replace the values.

| Variable | Purpose |
| --- | --- |
| `ESA_ACCESS_TOKEN` | PAT v2 for calling the [esa API v1](https://docs.esa.io/posts/102) |
| `ESA_CURRENT_TEAM` | esa team name, the subdomain of `esa.io` |
| `ESA_SECRET_TOKEN` | Secret for verifying the signatures of incoming esa webhooks |
| `SLACK_WEBHOOK_URL` | Slack Incoming Webhook URL for posting notifications |
| `WAKATIME_API_KEY` | WakaTime API key for fetching summaries in `jinaki:wakatime` |
| `PUBLICATION_PERIOD_DAYS` | Number of days to keep a daily report public, including the day it was created (default: `7`) |

#### Configure an esa webhook

Add a [Generic webhook](https://docs.esa.io/posts/37) in the settings of the team named in `ESA_CURRENT_TEAM`.
Enter the following values and save it as active.

| Setting | Value |
| --- | --- |
| Filter | `^/日報/` |
| URL | `https://<your-host>/esa/events` |
| Secret | The same value as `ESA_SECRET_TOKEN` |
| Event | on post update (WIP to ShipIt or ShipIt to ShipIt) |

![esa_webhook_setting.jpg](https://raw.githubusercontent.com/hico-horiuchi/jinaki/master/esa_webhook_setting.jpg)

The screenshot also enables on post create, but jinaki does not currently process that event.
Do not omit the filter, because jinaki does not check the category of a post itself.
Signatures are verified only in production.
Posts that are WIP, already shared, or past the publication period are neither shared nor notified.

#### Schedule Rake tasks

Run the following tasks once a day.
Their schedules are defined in `cron` of [app.json](app.json).

| Task | Behavior |
| --- | --- |
| `bundle exec rake jinaki:gc` | Remove the public links of daily reports past the publication period |
| `bundle exec rake jinaki:wakatime` | Comment the WakaTime summaries on the previous day's report |

`jinaki:wakatime` looks for a report named `日報/YYYY/MM/DD` and skips it if the summaries are already posted.

### References

- [OpenMoji](https://openmoji.org/)
