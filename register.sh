#!/bin/sh
printf "Client Secret: "
stty -echo
read SECRET
stty echo
echo
TOKEN=$(curl -s -X POST https://fleet-auth.prd.vn.cloud.tesla.com/oauth2/v3/token -H 'Content-Type: application/x-www-form-urlencoded' --data-urlencode 'grant_type=client_credentials' --data-urlencode 'client_id=150e6841-9481-4b0b-a1a2-0e0f4cd30c75' --data-urlencode "client_secret=$SECRET" --data-urlencode 'audience=https://fleet-api.prd.na.vn.cloud.tesla.com' | sed -n 's/.*"access_token":"\([^"]*\)".*/\1/p')
if [ -z "$TOKEN" ]; then
  echo "トークン取得に失敗しました"
  unset SECRET
  exit 1
fi
echo "トークン取得OK"
curl -s -w '\nHTTP %{http_code}\n' -X POST https://fleet-api.prd.na.vn.cloud.tesla.com/api/1/partner_accounts -H "Authorization: Bearer $TOKEN" -H 'Content-Type: application/json' -d '{"domain":"zeph-yavcon.github.io"}'
unset SECRET TOKEN

