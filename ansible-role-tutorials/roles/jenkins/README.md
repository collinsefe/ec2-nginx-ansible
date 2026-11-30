# Jenkins Role

A comprehensive Ansible role for deploying and managing Jenkins CI/CD server on macOS and Linux systems.

## Features

- ✅ Install/uninstall Jenkins CI/CD server
- ✅ Cross-platform support (macOS + Linux)
- ✅ Java/OpenJDK installation
- ✅ Jenkins service management
- ✅ Configuration templates
- ✅ Security settings
- ✅ Plugin management support

## Requirements

- Ansible 2.14+
- Supported OS:
  - macOS (via Homebrew)
  - Debian/Ubuntu (via apt)

## Role Variables

Default variables are defined in `defaults/main.yml`:

```yaml
jenkins_state: present           # 'present' to install, 'absent' to uninstall
jenkins_port: 8080              # Jenkins port
jenkins_home: /var/lib/jenkins  # Jenkins home directory
jenkins_user: jenkins           # Jenkins system user
jenkins_java_package: openjdk-11-jdk  # Java package
jenkins_admin_username: admin   # Admin username
jenkins_admin_password: admin123 # Admin password
jenkins_executors: 2            # Number of build executors
jenkins_csrf_protection: true   # Enable CSRF protection
```

## Usage

### Install Jenkins

```bash
ansible-playbook playbook-jenkins.yml
```

### Uninstall Jenkins

```bash
ansible-playbook playbook-jenkins.yml -e "jenkins_state=absent"
```

### Custom Configuration

Override variables from command line:

```bash
ansible-playbook playbook-jenkins.yml \
  -e "jenkins_port=9000" \
  -e "jenkins_executors=4" \
  -e "jenkins_admin_password=mysecurepass"
```

## Files

- `tasks/main.yml` - Installation and configuration tasks
- `handlers/main.yml` - Service handlers (restart, start)
- `defaults/main.yml` - Default variables
- `templates/jenkins-config.xml.j2` - Jenkins configuration template

## Handlers

- `Restart Jenkins` - Restart Jenkins service (Linux)
- `Restart Jenkins on macOS` - Restart Jenkins on macOS
- `Start Jenkins` - Start Jenkins service
- `Start Jenkins on macOS` - Start Jenkins on macOS

## Example Playbook

```yaml
---
- name: Deploy Jenkins
  hosts: localhost
  connection: local
  vars:
    jenkins_port: 8080
    jenkins_admin_password: secure_password_here
    jenkins_state: present
  roles:
    - jenkins
```

## Installation Steps

1. Install required Java:
   - macOS: OpenJDK via Homebrew
   - Linux: OpenJDK 11 via apt

2. Add Jenkins repository (Linux only)

3. Install Jenkins package

4. Create Jenkins home directory

5. Start Jenkins service

6. Wait for initialization

## Post-Installation

After Jenkins is installed:

1. Access Jenkins at: `http://localhost:{{ jenkins_port }}`
2. Use default credentials: `admin` / `admin123`
3. Change default password immediately
4. Install plugins as needed
5. Configure your CI/CD pipelines

## Uninstallation

The role supports complete uninstallation:

```bash
ansible-playbook playbook-jenkins.yml -e "jenkins_state=absent"
```

This will:
- Stop Jenkins service
- Disable Jenkins service
- Remove Jenkins package
- Purge Jenkins configuration (Linux)

## Cross-Platform Support

### macOS
- Uses Homebrew for installation
- Jenkins service via brew services
- OpenJDK from Homebrew

### Linux (Debian/Ubuntu)
- Uses apt package manager
- Jenkins service via systemctl
- OpenJDK 11 from Debian repositories

## Security Considerations

- Change default admin password after installation
- Enable CSRF protection (enabled by default)
- Configure authentication strategy
- Restrict SSH access
- Use HTTPS in production
- Keep Jenkins updated
- Manage plugin updates

## Troubleshooting

### Jenkins won't start
- Check Java installation: `java -version`
- Review Jenkins logs: `/var/log/jenkins/jenkins.log`
- Ensure port is not in use: `lsof -i :8080`

### Permission denied errors
- Check Jenkins user/group permissions
- Ensure `/var/lib/jenkins` has correct ownership
- Run with appropriate privileges

### Port already in use
- Change port in configuration: `-e "jenkins_port=9000"`
- Or free up port 8080: `lsof -i :8080 | kill -9 <PID>`

## References

- [Jenkins Official Documentation](https://www.jenkins.io/doc/)
- [Jenkins Configuration](https://www.jenkins.io/doc/book/system-administration/)
- [Jenkins Plugins](https://plugins.jenkins.io/)

## License

MIT
