# hacknet-deploy    1  exit


sudo apt update
sudo apt install ansible

sudo apt update
sudo apt install sshpass


# Send each team the nodes.ini 


use the nodes.ini

config_p2p/config_a.yml 
config_proxy/config_a.yml


make upload_configs CLUSTER=p2p_nodes_cluster_a

cd mump2p-cli
make build
sudo mv mump2p-linux /usr/local/bin

source ./scripts/subscribe.sh
source ./scripts/publish.sh
