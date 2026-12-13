# Magento Open Source 2.4.9 migration preflight

Run the [Ironlined CLI](https://github.com/Ironlined/magento-readiness) on a trusted Linux runner with Bash, Git, PHP 8.2 or newer in the 8.x series and Composer 2. It downloads the CLI at a pinned commit and installs locked tool dependencies separately from the store. No AWS credentials required.

Use a private repository and an idle copy. Prepare composer.json, composer.lock, vendor/composer/installed.json, local media directory and any custom code and theme directories. Do not upload customer data or credentials. Package names may appear in job logs. Do not run on untrusted pull requests or a live store.

```yaml
name: Check a store
on: workflow_dispatch
permissions:
  contents: read
jobs:
  inspect:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
        with:
          persist-credentials: false
      - uses: Ironlined/magento-readiness-action@v1.0.0
        with:
          directory: store
          php-version: '8.5.0'
```

A review finding or incomplete inventory fails the step. A clean result still requires manual checks of payments, extensions, database settings, search, checkout and recovery. The stock migration baseline is Bitnami Lightsail 2.4.8-p3. A customized installation can require a different path. See the [checklist](https://ironlined.dev/magento-checker.html) and [cost calculator](https://ironlined.dev/magento-cost.html). Report sensitive issues privately to security@ironlined.dev.
