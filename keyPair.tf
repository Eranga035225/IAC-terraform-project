resource "aws_key_pair" "dov-key2" {
  key_name   = "dov-key2"
  public_key = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIFxt/3TvlkQTHD/nKXHTLrc+BgAYcEj+w4Uil43fb04r erang@Eraa-PC"
}


resource "aws_key_pair" "devops11_key" {
  key_name   = "devops11_key"
  public_key = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIEgGazBEhnJRdrw07SKTqizVaFGzue3WbHb3nbtwjnZE erang@Eraa-PC"

}