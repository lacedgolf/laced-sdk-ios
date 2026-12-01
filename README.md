# LacedSDK

Swift package for LacedSDK. Installing it needs a partner key from Laced.

Requirements: Xcode 26.5 or later, iOS 16.0 or later.

## 1. Save your key (once per Mac)

You'll receive a partner ID and a key from Laced. In Terminal, run:

```bash
echo "machine lacedsdk-downloads-764375485516.us-central1.run.app login <your partner ID> password <your key>" >> ~/.netrc
chmod 600 ~/.netrc
```

`chmod 600` makes the file readable only by your user. Xcode reads the key from
this file whenever it downloads the SDK; you never paste it into Xcode.

Treat the key like a password: don't commit it to a repository or share it
outside your team.

## 2. Add the package in Xcode

1. **File → Add Package Dependencies…**
2. Enter `https://github.com/whiterabbitgroup/laced-sdk-ios`
3. Choose a version (we recommend **Exact Version** while the SDK is 0.x) and click **Add Package**.
4. Add the **LacedSDK** library to your app target.

Then `import LacedSDK`. The full integration guide is in the SDK's README.

## Build servers (CI)

Store the partner ID and key as secrets in your CI, and write the same line
before building:

```bash
echo "machine lacedsdk-downloads-764375485516.us-central1.run.app login $LACED_PARTNER_ID password $LACED_SDK_KEY" >> ~/.netrc
chmod 600 ~/.netrc
```

## Troubleshooting

- **"failed downloading … badResponseStatusCode(401)"**: the key is missing,
  mistyped, or no longer active. Check the `machine` name matches
  `lacedsdk-downloads-764375485516.us-central1.run.app` exactly, then contact Laced if it persists.
- **Changed the key but Xcode still fails**: File → Packages → Reset Package Caches, then try again.

## Versions

See [CHANGELOG.md](CHANGELOG.md). Published versions never change; fixes come as new versions.
