# This file is not to be imported
# https://ryantm.github.io/agenix/tutorial/

let 
    publicKey = ""; # Define the public key located at /etc/ssh
in
{
    "Wifi-UNSC.age".publicKeys = [ publicKey ];
}   