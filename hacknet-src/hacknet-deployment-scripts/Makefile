HOSTS_FILE ?= hosts_hackathon.ini
BOOTSTRAP_NODE_INDEX ?= 12
NUM_PROXIES ?= 4

define extract_hosts
$(if $(strip $(1)),$(shell awk '/ansible_host=/ {print $$2}' $(1) | cut -d'=' -f2),)
endef

check_hackathon_hosts: ## Check connectivity to hackathon hosts (requires HOSTS_FILE=)
	@echo "Checking connectivity to hackathon hosts..."
	@HOSTS="$(call extract_hosts,$(HOSTS_FILE))"; \
	echo "================= Checking hosts from $(HOSTS_FILE) ================="; \
	for host in $$HOSTS; do \
		echo -n "$$host: "; \
		if timeout 5 nc -z $$host 22 2>/dev/null; then \
			echo "SSH port open"; \
		else \
			echo "SSH port closed/unreachable"; \
		fi; \
	done

upload_configs: ## Upload configuration files to servers (usage: make upload_configs CLUSTER=p2p_nodes_cluster_c)
	ansible-playbook -i ./nodes.ini upload_configs.yml -u optimumuser --ask-pass --ask-become-pass --limit $(CLUSTER)

deploy_clusters: ## Deploy clusters (usage: make deploy_clusters CLUSTER=p2p_nodes_cluster_c)
	ansible-playbook -i ./nodes.ini deploy_clusters.yml -u optimumuser --ask-pass --ask-become-pass --limit $(CLUSTER) --extra-vars "target_cluster=$(CLUSTER) num_proxies=$(NUM_PROXIES)"

stop_and_remove_containers: ## Stop and remove containers (usage: make stop_and_remove_containers CLUSTER=p2p_nodes_cluster_c)
	ansible-playbook -i ./nodes.ini stop_and_remove_containers.yml -u optimumuser --ask-pass --ask-become-pass --limit $(CLUSTER) --extra-vars "target_cluster=$(CLUSTER)"


help:
	@grep -E '^[a-zA-Z0-9_-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-30s\033[0m %s\n", $$1, $$2}'
	
.DEFAULT_GOAL := help
.PHONY: help  check_hackathon_hosts upload_configs stop_and_remove_containers
