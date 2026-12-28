# Notice

The thirteen `*.json` files of PayPal's description in this folder are copied from
https://github.com/paypal/paypal-rest-api-specifications at commit `1d6f9b9ef2c04cac3e06762addbcb02c5cf93a01`
(committed 10 December 2026), from its folder `openapi`, where they have the same names. They were copied on
28 December 2026; it was then the newest commit there. They are licensed under the Apache License 2.0, the text of
which is in `LICENSE`, unchanged from that commit. PayPal's repository holds no notice file.

The files were not changed: each is byte-identical to the one at that commit. `profile.json` and `record*.json` are ours.

## How they are joined

The thirteen files describe APIs at one address, so they are one namespace, `PayPal`: `profile.json` joins twelve
to `checkout_orders_v2.json`. A schema name that two files use for two different shapes keeps the first file's
shape, and the other is renamed after its file (`renames`).

## Corrections

The generator reads the descriptions with the corrections of `profile.json`.

| Correction | Source |
|---|---|
| No file's `servers` are used; the caller chooses the sandbox or the live address | eleven files list both `https://api-m.sandbox.paypal.com` and `https://api-m.paypal.com`; the two that list one list the live one |
| `securitySchemes` are not used; the access token is set by hand | the files differ only in the scopes they list |
| The `format` values that start with `ppaas_`, `payer_v1` or `merchant_common_`, and the extensions `x-enumDescriptions`, `x-security-classification`, `x-exampleFlows` and `x-samples`, are taken out | they are PayPal's own marks, which JSON Schema gives no meaning, and they made one shape look like two |
| `minLength` and `maxLength` of `payment_id` and `refund_id` are numbers | JSON Schema; the file writes them as strings |
| `value` of a patch states no `type` | a list of every JSON type restricts nothing |
| The reply of `generate-qr-code` is given as its bytes | the operation's own description says it gives a PNG image in Base64; no content is stated |
