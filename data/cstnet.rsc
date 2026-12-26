# CSTNET entries: 38 (atomic import via CSTNET_tmp)
/ip firewall address-list remove [find where list="CSTNET_tmp"]
/ip firewall address-list
add list="CSTNET_tmp" address=1.8.1.0/24
add list="CSTNET_tmp" address=1.8.8.0/24
add list="CSTNET_tmp" address=49.210.0.0/15
add list="CSTNET_tmp" address=60.245.128.0/17
add list="CSTNET_tmp" address=64.96.4.0/23
add list="CSTNET_tmp" address=101.252.0.0/15
add list="CSTNET_tmp" address=103.2.208.0/22
add list="CSTNET_tmp" address=119.78.0.0/15
add list="CSTNET_tmp" address=124.16.0.0/15
add list="CSTNET_tmp" address=159.226.0.0/16
add list="CSTNET_tmp" address=202.38.128.0/23
add list="CSTNET_tmp" address=202.122.32.0/21
add list="CSTNET_tmp" address=202.127.0.0/21
add list="CSTNET_tmp" address=202.127.16.0/20
add list="CSTNET_tmp" address=202.127.144.0/20
add list="CSTNET_tmp" address=202.127.200.0/21
add list="CSTNET_tmp" address=202.173.8.0/22
add list="CSTNET_tmp" address=202.173.14.0/23
add list="CSTNET_tmp" address=203.99.30.0/23
add list="CSTNET_tmp" address=203.119.80.0/24
add list="CSTNET_tmp" address=203.119.83.0/24
add list="CSTNET_tmp" address=210.72.0.0/17
add list="CSTNET_tmp" address=210.72.128.0/19
add list="CSTNET_tmp" address=210.73.0.0/18
add list="CSTNET_tmp" address=210.75.224.0/19
add list="CSTNET_tmp" address=210.76.192.0/19
add list="CSTNET_tmp" address=210.77.0.0/19
add list="CSTNET_tmp" address=210.77.64.0/19
add list="CSTNET_tmp" address=223.0.1.0/24
add list="CSTNET_tmp" address=223.0.2.0/24
add list="CSTNET_tmp" address=223.0.8.0/22
add list="CSTNET_tmp" address=223.0.12.0/23
add list="CSTNET_tmp" address=223.0.15.0/24
add list="CSTNET_tmp" address=223.0.16.0/24
add list="CSTNET_tmp" address=223.0.30.0/24
add list="CSTNET_tmp" address=223.0.41.0/24
add list="CSTNET_tmp" address=223.0.126.0/24
add list="CSTNET_tmp" address=223.192.0.0/15
{
:local actual [:len [/ip firewall address-list find where list="CSTNET_tmp"]]
:if ($actual != 38) do={ :error "CSTNET count mismatch: expected 38 got $actual, old list kept" }
/ip firewall address-list remove [find where list="CSTNET"]
/ip firewall address-list set [find where list="CSTNET_tmp"] list="CSTNET"
}
