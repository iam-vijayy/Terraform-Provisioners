resource "aws_instance" "my-web" {
  ami                         = "ami-02b8269d5e85954ef"
  instance_type               = "t2.micro"
  key_name                    = "myacc"
  ebs_block_device {
    device_name = "/dev/sda1"
    volume_size = 10
  }
  associate_public_ip_address = "true"
  vpc_security_group_ids      = ["sg-026878b32ae6d6e10"]
  tags = {
    Name = "My-Web"
  }

connection {
    type = "ssh"
    user = "ubuntu"
    private_key = file("myacc.pem")
    host = aws_instance.my-web.public_ip
}

provisioner "file" {
    source = "index.html"
    destination = "/home/ubuntu/index.html"
}
provisioner "remote-exec" {
    inline = [
        "sudo apt update",
        "sudo apt install nginx -y",
        "sudo systemctl enable nginx",
        "sudo systemctl start nginx",
        "sudo cp -r /home/ubuntu/index.html /var/www/html/"
        ]
    }
}
output "My_VM_Public_IP" {
    value = aws_instance.my-web.public_ip
}
output "My_VM_Private_IP" {
    value = aws_instance.my-web.private_ip
}