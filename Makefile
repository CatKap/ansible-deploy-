

meta:
	ansible-playbook ./metabook.yaml -K 

init:
	ansible-playbook ./playbook-00-init.yaml -i inventory.yml 

front:
	ansible-playbook playbook-10-front-deploy.yaml -i ./inventory.yml

repos:
	ansible-playbook ./playbook-01-repos.yaml -i inventory.yml

build:
	ansible-playbook ./playbook-02-onhost-build.yaml -i inventory.yml

deploy:
	ansible-playbook ./playbook-03-compose-deploy.yaml -i inventory.yml

router:
	ansible-playbook ./playbook-04-nginx-router.yaml -i ./inventory.yml

api: repos build deploy router


