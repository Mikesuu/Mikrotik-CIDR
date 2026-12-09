/ipv6 firewall address-list remove [find where list="CSTNET6"]
/ipv6 firewall address-list
:do { add list="CSTNET6" address=2001:cc0::/32 } on-error={}
:do { add list="CSTNET6" address=2001:dcc:501::/48 } on-error={}
:do { add list="CSTNET6" address=2400:9580:300::/48 } on-error={}
:do { add list="CSTNET6" address=2400:dd00::/28 } on-error={}
:do { add list="CSTNET6" address=2401:8d00:3::/48 } on-error={}
:do { add list="CSTNET6" address=2401:8d00:7::/48 } on-error={}
:do { add list="CSTNET6" address=2401:8d00:12::/48 } on-error={}
:do { add list="CSTNET6" address=2401:de00::/32 } on-error={}
:do { add list="CSTNET6" address=2620:57:4004::/47 } on-error={}
:do { add list="CSTNET6" address=2a0e:dbc0::/46 } on-error={}
