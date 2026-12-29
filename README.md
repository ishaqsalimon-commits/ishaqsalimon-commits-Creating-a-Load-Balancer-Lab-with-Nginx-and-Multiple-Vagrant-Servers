# Nginx Load Balancer Lab with Multiple Vagrant Servers

## Project Overview

This project demonstrates how to build and configure an Nginx load balancer using Vagrant and VirtualBox.

The lab consists of four Ubuntu virtual machines:
- One Nginx load balancer.
- Three backend web servers.

The Nginx load balancer distributes incoming HTTP requests across the three backend web servers using the **Round-Robin load-balancing algorithm**.

## Architecture

```text
                  Client / Web Browser
                          |
                          |
                   Nginx Load Balancer
                     192.168.56.10
                          |
              Round-Robin Load Balancing
                          |
             +------------+------------+
             |            |            |
             v            v            v
         Web Server 1  Web Server 2  Web Server 3
         192.168.56.11 192.168.56.12 192.168.56.13
```

## Technologies Used

- **Vagrant** – Virtual machine management and automation.
- **VirtualBox** – Virtualisation platform.
- **Ubuntu 22.04 LTS** – Operating system for all virtual machines.
- **Nginx** – Web server and reverse proxy load balancer.
- **Bash** – Automated provisioning scripts.
- **PowerShell** – Windows command-line environment.

## Project Structure

```text
load_balancer_lab/
│
├── Vagrantfile
│
└── provision/
    ├── nginx.sh
    └── webserver.sh
```

### File Descriptions

| File | Description |
|---|---|
| `Vagrantfile` | Defines and configures all four virtual machines. |
| `nginx.sh` | Installs and configures Nginx as the load balancer. |
| `webserver.sh` | Installs Nginx and creates a unique webpage on each backend server. |

## Virtual Machine Configuration

| Virtual Machine | Private IP Address | Role |
|---|---|---|
| nginx | 192.168.56.10 | Load Balancer |
| web1 | 192.168.56.11 | Backend Web Server 1 |
| web2 | 192.168.56.12 | Backend Web Server 2 |
| web3 | 192.168.56.13 | Backend Web Server 3 |

All virtual machines use the Ubuntu Jammy 64-bit Vagrant box.

## Installation and Setup

### Prerequisites

Before starting, ensure the following software is installed:

1. [VirtualBox](https://www.virtualbox.org/)
2. [Vagrant](https://developer.hashicorp.com/vagrant/install)
3. Windows PowerShell or a compatible terminal.

### Step 1: Clone the Repository

```bash
git clone https://github.com/ishaqsalimon-commits-Creating-a-Load-Balancer-Lab-with-Nginx-and-Multiple-Vagrant-Servers.git
```

Navigate into the project directory:

```bash
cd load_balancer_lab
```

### Step 2: Validate the Vagrantfile

Run:

```bash
vagrant validate
```

Expected output:

```text
Vagrantfile validated successfully.
```

### Step 3: Start the Virtual Machines

Run:

```bash
vagrant up
```

This command creates and starts all four virtual machines.

### Step 4: Check VM Status

Run:

```bash
vagrant status
```

Expected result:

```text
nginx    running (virtualbox)
web1     running (virtualbox)
web2     running (virtualbox)
web3     running (virtualbox)
```

![Screenshot-1](Screenshot-1.png)

## Nginx Load Balancer Configuration

The Nginx load balancer uses an upstream block to define the three backend servers.

```nginx
upstream web_servers {
    server 192.168.56.11:80;
    server 192.168.56.12:80;
    server 192.168.56.13:80;
}

server {
    listen 80;
    server_name _;

    location / {
        proxy_pass http://web_servers;

        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
    }
}
```

Nginx distributes requests across the backend servers using round-robin by default.

## Testing the Load Balancer

### Step 1: Access the Individual Web Servers

Open the following URLs in a browser:

| Server | URL |
|---|---|
| Web Server 1 | http://192.168.56.11 |

![Screenshot-2](Screenshot-2.png)

| Web Server 2 | http://192.168.56.12 |

![Screenshot-3](Screenshot-3.png)

| Web Server 3 | http://192.168.56.13 |

![Screenshot-4](Screenshot-4.png)

Each server displays a unique webpage identifying its server number and IP address.

### Step 2: Access the Load Balancer

Open:

```text
http://192.168.56.10
```

The request is forwarded to one of the three backend web servers.

### Step 3: Test Round-Robin Distribution

Run the following PowerShell command to send nine HTTP requests to the load balancer:

```powershell
1..9 | ForEach-Object {
    curl.exe -s "http://192.168.56.10/?test=$_"
    Write-Host "`n--------------------"
}
```

### Step 4: Verify the Results

The test successfully returned responses from all three backend servers.

| Request | Response |
|---|---|
| 1 | Web Server 1 |
| 2 | Web Server 3 |
| 3 | Web Server 2 |
| 4 | Web Server 1 |
| 5 | Web Server 3 |
| 6 | Web Server 2 |
| 7 | Web Server 1 |
| 8 | Web Server 3 |
| 9 | Web Server 2 |

**Test Summary:**

- Total HTTP requests: 9
- Web Server 1 responses: 3
- Web Server 2 responses: 3
- Web Server 3 responses: 3
- All nine requests returned the expected backend webpage.

This confirms that the Nginx load balancer successfully distributes requests across all three backend servers.

## Useful Vagrant Commands

| Command | Purpose |
|---|---|
| `vagrant up` | Start all virtual machines. |
| `vagrant halt` | Shut down all virtual machines. |
| `vagrant status` | Display VM states. |
| `vagrant reload` | Restart virtual machines. |
| `vagrant ssh nginx` | Connect to the load balancer. |
| `vagrant ssh web1` | Connect to Web Server 1. |
| `vagrant ssh web2` | Connect to Web Server 2. |
| `vagrant ssh web3` | Connect to Web Server 3. |
| `vagrant destroy` | Remove the virtual machines. |

## Learning Outcomes

Through this project, I gained practical experience in:

- Creating and managing multiple virtual machines with Vagrant.
- Configuring private networking between virtual machines.
- Automating server provisioning with Bash scripts.
- Installing and configuring Nginx.
- Setting up an Nginx reverse proxy.
- Implementing round-robin load balancing.
- Testing HTTP connectivity between servers.
- Monitoring Nginx access logs.
- Verifying request distribution across multiple backend servers.

## Conclusion

This project successfully demonstrates how to configure an Nginx load balancer with three backend web servers using Vagrant and VirtualBox.

All four virtual machines were successfully started, and nine HTTP requests were distributed evenly across the three backend servers.

The project provides a practical introduction to load balancing, reverse proxies, virtualisation, networking, and infrastructure automation.
