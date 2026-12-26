# CSTNET6 entries: 9 (atomic import via CSTNET6_tmp)
/ipv6 firewall address-list remove [find where list="CSTNET6_tmp"]
/ipv6 firewall address-list
add list="CSTNET6_tmp" address=2001:cc0::/32
add list="CSTNET6_tmp" address=2001:dcc:501::/48
add list="CSTNET6_tmp" address=2400:9580:300::/48
add list="CSTNET6_tmp" address=2400:dd00::/28
add list="CSTNET6_tmp" address=2401:8d00:3::/48
add list="CSTNET6_tmp" address=2401:8d00:7::/48
add list="CSTNET6_tmp" address=2401:8d00:12::/48
add list="CSTNET6_tmp" address=2401:de00::/32
add list="CSTNET6_tmp" address=2620:57:4004::/47
{ :local actual [:len [/ipv6 firewall address-list find where list="CSTNET6_tmp"]]; :if ($actual != 9) do={ :error "CSTNET6 count mismatch: expected 9 got $actual, old list kept" }; /ipv6 firewall address-list remove [find where list="CSTNET6"]; /ipv6 firewall address-list set [find where list="CSTNET6_tmp"] list="CSTNET6"; }
