{

services.dnsmasq = {
  enable = true;
  settings = {
    address = [ 
      "/.local/127.0.0.1"
    ];
    listen-address = "127.0.0.1";
    no-hosts = true;
    expand-hosts = false;
    domain-needed = false;
    bogus-priv = false;
  };
};

networking.nameservers = [ "127.0.0.1" "8.8.8.8" ];
  
networking.extraHosts = ''
  127.0.0.1   localhost
  ::1         localhost
'';

}
