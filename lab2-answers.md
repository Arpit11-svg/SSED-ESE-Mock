# Lab 2 – Container Image Publishing and VM Deployment

## Question
Outline the end-to-end steps required to move a locally built
container image to a running state on a remote VM instance.

## Answer

1. Create Dockerfiles and build frontend and backend images.
2. Start a local Docker Registry on port 5000.
3. Tag both images using registry addresses and semantic
   versioning (1.0.0).
4. Push the tagged images to the Docker Registry.
5. Provision an Ubuntu virtual machine using VirtualBox.
6. Install Docker Engine and Docker Compose inside the VM.
7. Configure SSH key authentication and UFW firewall rules
   to permit only SSH and HTTP inbound traffic.
8. Establish an SSH reverse tunnel to access the host registry.
9. Pull the published frontend and backend images onto the VM.
10. Transfer Docker Compose configuration, environment variables
    and database initialization scripts securely using SSH.
11. Start all four containers in detached mode using Docker Compose.
12. Verify container health, network isolation and application
    accessibility through the VM IP address.

The application was successfully deployed at http://192.168.56.10
and passed all five Lab 2 verification tests.
