# This file is not to be imported
# https://ryantm.github.io/agenix/tutorial/

let 
    publicKey = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIIGiQ4R7PgkSq8yKHZ3xkGpyqKpw3vnTnelFZ7NU4asZ"; # Define the public key located at /etc/ssh
in
{
    "Wifi-UNSC.age".publicKeys = [ publicKey ];
}   