#!/bin/bash

# publish script

#for i in `seq 1 100`; do 
#    string=$(openssl rand -base64 2000 | head -c 50);  
#    /mnt/storage/Optimum/optimum-dev-setup-guide/grpc_p2p_client/p2p-client -mode=publish -topic=mytopic --addr=${P2P_IP}:33212 -msg="$string"  
#done


PROXY_IP=34.186.45.137

for i in `seq 1 20`; do 
    string=$(openssl rand -base64 4000 | head -c 3440);  
    mump2p-linux  publish --debug  --message="${string}" --topic="mytopic" --service-url="http://${PROXY_IP}:8080"
done
