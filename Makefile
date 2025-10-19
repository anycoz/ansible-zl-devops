
all: deploy

init: init-aliyun

init-aliyun:
	ansible-galaxy collection install -r requirements.txt

deploy:
	@#ANSIBLE_DEBUG=0 ansible-playbook site.yaml --limit servers
	@# --limit "webservers"
	@# --limit "all:!dbservers"
	@# --limit 'ubuntu@orb,xxxx001'
	@# ansible-playbook -i inventory.ini site.yaml -e 'target_hosts=ubuntu@orb'
	ansible-playbook -i 'ubuntu@orb,someworkstation' site.yaml -e '{
  "services": {
    "list": [
      {
        "jar_file": "/Volumes/VolHack/work/ask/ops/zhuli-deploy-job/winstone-0.9.10.jar",
        "app_name": "winstone",
        "service_name": "winstone",
        "jar_port": 7221,
        "args": "--webroot /tmp",
        "validate_certs": "no",
        "host": "ubuntu@orb"
      },
      {
        "jar_file": "winstone-0.9.10.jar",
        "app_name": "xopstone",
        "service_name": "xopstone",
        "jar_port": 7221,
        "args": "--webroot /tmp",
        "validate_certs": "no",
        "host": "someworkstation"
      }
    ]
  }
}'

clean:

ping:
	ansible all -m ping

echo:
	ansible all -m command -a "echo Hello World"
