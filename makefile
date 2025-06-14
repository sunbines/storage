all: build_resource_agents build_global

build_resource_agents:
	$(MAKE) -C resource-agents

build_global:
	$(MAKE) -C global


