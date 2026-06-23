#!/usr/bin/env bash
set -euo pipefail

TOKEN='eyJhbGciOiJSUzI1NiIsInR5cCIgOiAiSldUIiwia2lkIiA6ICI4QXFNc1VGTW1zS2NnQWxrckpJelBienMybWFvX0tCX3FfZW4tNkwwN0xnIn0.eyJleHAiOjE3ODE3MDUxMDMsImlhdCI6MTc4MTcwNDgwMywiYXV0aF90aW1lIjoxNzgxNzA0NjQyLCJqdGkiOiJvbnJ0YWM6OTg0NTJjY2EtOGY4NS1kOWE0LTRjZGYtZjQxNmQwZjZhOGZmIiwiaXNzIjoiaHR0cHM6Ly9pZHAuZGVmZW5zZXBvaW50LmNvbS9hdXRoL3JlYWxtcy9kZWZlbnNlcG9pbnQiLCJzdWIiOiJmYTM1NGFlYS1iMjJiLTQ2MDYtOWJjMy1iYjMyZjBlMWZlNTUiLCJ0eXAiOiJCZWFyZXIiLCJhenAiOiJNZW5kQmVuY2htYXJrUGxhdGZvcm0iLCJzaWQiOiI4MjE5MDdkYi1lYTk0LWJkYTktZDE0Ny1lNjdjZTgwYWNiZTQiLCJhY3IiOiIwIiwiYWxsb3dlZC1vcmlnaW5zIjpbIioiXSwic2NvcGUiOiJvcGVuaWQgcHJvZmlsZSBlbWFpbCIsImVtYWlsX3ZlcmlmaWVkIjp0cnVlLCJuYW1lIjoiTHVjYSBBZ3JhIiwicHJlZmVycmVkX3VzZXJuYW1lIjoibHVjYUBkZWZlbnNlcG9pbnQuY29tIiwiZ2l2ZW5fbmFtZSI6Ikx1Y2EiLCJmYW1pbHlfbmFtZSI6IkFncmEiLCJlbWFpbCI6Imx1Y2FAZGVmZW5zZXBvaW50LmNvbSJ9.KuE5WPsRDJqX_dN67x_hDGBH5uWgr_ziqLnHhZBn36Mln1OVKZ2sYpMeHeammT8n-5qu0__5DTLPsF0bw3GqxOqS5KqiMECQRw6WA0P-USwZU1b1aUGYbN3xILVaN4KJEgpweGDAKjfKTuamVTXj6MqNhhLuoB8-UFZ4Y5IrpmxJ4Y0NNcIIHeX_xaX2jSOcIUQsdJ3iDMiJppYYKzpuYyutgjN9FZakq85V_0K0EmSktuAPiawjI4nOwXiq4yf6oblTBQePewfD_Hfj8omKZi8L9P5d1Ezt_CXWu-r0lVPPkZveG8g0eX1ETpR39xZ7Nyfz4vefAk5wDXDY_W05Pg'
API='https://benchmark-platform.defensepoint.com/api/scan/1463/finding/manually'
BASE='https://github.com/scala-benchmark/scala-play-realworld-example-app/blob/main'

submit() {
  curl "$API" \
    -H 'accept: */*' \
    -H "authorization: Bearer $TOKEN" \
    -H 'content-type: application/json' \
    -H 'origin: https://benchmark-platform.defensepoint.com' \
    --data-raw "$1"
  echo
}

# CWE-287 — Improper Authentication
submit '{"title":"Improper Authentication","description":"When an actor claims to have a given identity, the product does not prove or insufficiently proves that the claim is correct.","source":"'"$BASE"'/app/users/controllers/UserController.scala#L227","sink":"'"$BASE"'/app/users/services/WebhookAuthenticator.scala#L31","cwes":["CWE-287"],"path":"WebhookAuthenticator.scala:31"}'

# CWE-470 — Unsafe Reflection
submit '{"title":"Use of Externally-Controlled Input to Select Classes or Code (Unsafe Reflection)","description":"The product uses external input with reflection to select which classes or code to use, but it does not sufficiently prevent the input from selecting improper classes or code.","source":"'"$BASE"'/app/articles/controllers/ArticleController.scala#L170","sink":"'"$BASE"'/app/articles/services/ArticleReadService.scala#L168","cwes":["CWE-470"],"path":"ArticleReadService.scala:168"}'

# CWE-88 — Argument Injection
submit '{"title":"Improper Neutralization of Argument Delimiters in a Command (Argument Injection)","description":"The product constructs a string for a command to be executed by a separate component in another control sphere, but it does not properly delimit the intended arguments, options, or switches within that command string.","source":"'"$BASE"'/app/articles/ArticleComponents.scala#L104","sink":"'"$BASE"'/app/articles/services/ArticleWriteService.scala#L74","cwes":["CWE-88"],"path":"ArticleWriteService.scala:74"}'

# CWE-99 — Resource Injection
submit '{"title":"Improper Control of Resource Identifiers (Resource Injection)","description":"The product receives input from an upstream component, but it does not restrict or incorrectly restricts the input before it is used as an identifier for a resource that may be outside the intended sphere of control.","source":"'"$BASE"'/app/articles/ArticleComponents.scala#L108","sink":"'"$BASE"'/app/commons/repositories/DbConfigHelper.scala#L27","cwes":["CWE-99"],"path":"DbConfigHelper.scala:27"}'

# CWE-321 — Use of Hard-coded Cryptographic Key
submit '{"title":"Use of Hard-coded Cryptographic Key","description":"The use of a hard-coded cryptographic key significantly increases the possibility that encrypted data may be recovered.","source":"'"$BASE"'/app/users/services/ProfileService.scala#L71","sink":"'"$BASE"'/app/users/services/ProfileService.scala#L76","cwes":["CWE-321"],"path":"ProfileService.scala:76"}'

# CWE-338 — Cryptographically Weak PRNG
submit '{"title":"Use of Cryptographically Weak Pseudo-Random Number Generator (PRNG)","description":"The product uses a Pseudo-Random Number Generator (PRNG) in a security context, but the PRNGs algorithm is not cryptographically strong.","source":"'"$BASE"'/app/users/controllers/UserController.scala#L236","sink":"'"$BASE"'/app/users/controllers/UserController.scala#L240","cwes":["CWE-338"],"path":"UserController.scala:240"}'

# CWE-614 — Sensitive Cookie Without 'Secure' Attribute (source == sink)
submit '{"title":"Sensitive Cookie in HTTPS Session Without Secure Attribute","description":"The Secure attribute for sensitive cookies in HTTPS sessions is not set, which could cause the user agent to send those cookies in plaintext over an HTTP session.","source":"'"$BASE"'/app/authentication/services/SessionCookiePolicy.scala#L24","sink":"'"$BASE"'/app/authentication/services/SessionCookiePolicy.scala#L24","cwes":["CWE-614"],"path":"SessionCookiePolicy.scala:24"}'

# CWE-1004 — Sensitive Cookie Without 'HttpOnly' Flag (source == sink)
submit '{"title":"Sensitive Cookie Without HttpOnly Flag","description":"The product uses a cookie to store sensitive information, but the cookie is not marked with the HttpOnly flag.","source":"'"$BASE"'/app/articles/services/ReadingPreferencePolicy.scala#L22","sink":"'"$BASE"'/app/articles/services/ReadingPreferencePolicy.scala#L22","cwes":["CWE-1004"],"path":"ReadingPreferencePolicy.scala:22"}'
