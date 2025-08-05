#!/bin/env bash

#AliAccessKeyId=""
#AliAccessKeySecret=""

KEY_PATH=""
CRT_PATH=""

DOMAIN_LIST=(
    ""
)

CONFIG_PATH="/root/.aliyun/config.json"


KEY=`cat $KEY_PATH`
CRT=`cat $CRT_PATH`


CERT_NAME_PREFIX="LE_Caddy_auto_ssl_"
CERT_NAME="$CERT_NAME_PREFIX`date +'%Y_%m_%d'`"


echo "Uploading new cert: $CERT_NAME"

for d in "${DOMAIN_LIST[@]}"; do

    # /usr/local/bin/aliyun --region cn-hangzhou --access-key-id "$AliAccessKeyId" --access-key-secret "$AliAccessKeySecret" cdn SetCdnDomainSSLCertificate --DomainName "$d" --CertType upload --SSLProtocol on --SSLPub="$CRT" --SSLPri="$KEY"
    /usr/local/bin/aliyun --config-path $CONFIG_PATH cdn SetCdnDomainSSLCertificate --DomainName "$d" --CertType upload --SSLProtocol on --SSLPub "$CRT" --SSLPri "$KEY" --CertName "$CERT_NAME"

done

JSON_RES=`/usr/local/bin/aliyun cas ListUserCertificateOrder --OrderType UPLOAD`
OLD_CERT_ID=`echo $JSON_RES| jq -r ".CertificateOrderList[] |
    select(.Name | startswith(\"$CERT_NAME_PREFIX\")) |
    select(.Name != \"$CERT_NAME\") |
    .CertificateId"`

for id in $OLD_CERT_ID; do
        echo "removing old cert, id: $id"
        /usr/local/bin/aliyun --config-path $CONFIG_PATH cas DeleteUserCertificate --CertId $id
done
