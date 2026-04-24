resource "aws_instance" "web" {
  ami = var.amiID[var.region]

  instance_type          = "t3.micro"
  key_name               = "dov-key2"
  vpc_security_group_ids = [aws_security_group.dov-sg2.id]
  availability_zone      = var.zone1
  tags = {
    Name    = "Dove-Instance"
    Project = "Dove"
  }
  provisioner "file" {
    source      = "web.sh"
    destination = "/tmp/web.sh"
  }
  connection {
    type        = "ssh"
    user        = var.webuser
    private_key = file("dov-key2")
    host        = self.public_ip
  }

  provisioner "remote-exec" {
    inline = [
      "chmod +x /tmp/web.sh",
      "sudo /tmp/web.sh"
    ]
  }

  provisioner "local-exec" {
    command = "echo ${self.private_ip} >> private_ip.txt"
  }



}


resource "aws_ec2_instance_state" "web_state" {

  instance_id = aws_instance.web.id
  state       = "running"
}

output "webPublicIP" {
  description = "Public IP of the web server"
  value       = aws_instance.web.public_ip
}

output "webPrivateIP" {
  description = "Private IP of the web server"
  value       = aws_instance.web.private_ip
}

