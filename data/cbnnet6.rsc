# CBNNET6 entries: 60 (atomic import via CBNNET6_tmp)
/ipv6 firewall address-list remove [find where list="CBNNET6_tmp"]
/ipv6 firewall address-list
add list="CBNNET6_tmp" address=2400:6600::/32
add list="CBNNET6_tmp" address=2400:7100::/32
add list="CBNNET6_tmp" address=2400:ee00::/32
add list="CBNNET6_tmp" address=2401:800::/32
add list="CBNNET6_tmp" address=2401:1200::/48
add list="CBNNET6_tmp" address=2401:3880::/32
add list="CBNNET6_tmp" address=2401:3980::/32
add list="CBNNET6_tmp" address=2401:3a80::/32
add list="CBNNET6_tmp" address=2401:3b80::/32
add list="CBNNET6_tmp" address=2401:3c80::/32
add list="CBNNET6_tmp" address=2401:3d80::/32
add list="CBNNET6_tmp" address=2401:3e80::/32
add list="CBNNET6_tmp" address=2401:3f80::/32
add list="CBNNET6_tmp" address=2401:4180::/32
add list="CBNNET6_tmp" address=2401:4280::/32
add list="CBNNET6_tmp" address=2401:4380::/32
add list="CBNNET6_tmp" address=2401:4480::/32
add list="CBNNET6_tmp" address=2401:4580::/32
add list="CBNNET6_tmp" address=2401:4680::/32
add list="CBNNET6_tmp" address=2401:4780::/32
add list="CBNNET6_tmp" address=2401:4880::/32
add list="CBNNET6_tmp" address=2401:4a80::/32
add list="CBNNET6_tmp" address=2401:7700::/32
add list="CBNNET6_tmp" address=2401:7d40::/32
add list="CBNNET6_tmp" address=2401:7e00::/32
add list="CBNNET6_tmp" address=2401:a540::/32
add list="CBNNET6_tmp" address=2401:ca00::/32
add list="CBNNET6_tmp" address=2401:ce00::/32
add list="CBNNET6_tmp" address=2402:6fc0::/48
add list="CBNNET6_tmp" address=2403:600::/32
add list="CBNNET6_tmp" address=2403:4300::/32
add list="CBNNET6_tmp" address=2405:8280::/32
add list="CBNNET6_tmp" address=2405:e600:2::/48
add list="CBNNET6_tmp" address=2406:6100::/32
add list="CBNNET6_tmp" address=2407:9f00::/32
add list="CBNNET6_tmp" address=240a:4002:1b00::/40
add list="CBNNET6_tmp" address=240a:4080:8000::/35
add list="CBNNET6_tmp" address=240a:4088:a000::/35
add list="CBNNET6_tmp" address=240a:4090:8000::/34
add list="CBNNET6_tmp" address=240a:4093::/35
add list="CBNNET6_tmp" address=240a:40a8:8000::/35
add list="CBNNET6_tmp" address=240a:40c0:8200::/48
add list="CBNNET6_tmp" address=240a:40c0:8240::/48
add list="CBNNET6_tmp" address=240a:40c3:c200::/48
add list="CBNNET6_tmp" address=240a:40c3:c240::/48
add list="CBNNET6_tmp" address=240a:4180::/31
add list="CBNNET6_tmp" address=240a:41b8:8800::/40
add list="CBNNET6_tmp" address=240a:41b8:a000::/40
add list="CBNNET6_tmp" address=240a:41b8:d400::/40
add list="CBNNET6_tmp" address=240a:41b8:e400::/40
add list="CBNNET6_tmp" address=240a:41d6::/31
add list="CBNNET6_tmp" address=240a:4208::/30
add list="CBNNET6_tmp" address=240a:4224:9000::/44
add list="CBNNET6_tmp" address=240a:4224:a000::/44
add list="CBNNET6_tmp" address=240a:4224:c000::/44
add list="CBNNET6_tmp" address=240a:4224:d000::/44
add list="CBNNET6_tmp" address=240a:4224:e000::/44
add list="CBNNET6_tmp" address=240a:4225:1000::/44
add list="CBNNET6_tmp" address=240a:4225:3000::/44
add list="CBNNET6_tmp" address=240a:4230::/31
{
:local actual [:len [/ipv6 firewall address-list find where list="CBNNET6_tmp"]]
:if ($actual != 60) do={ :error "CBNNET6 count mismatch: expected 60 got $actual, old list kept" }
/ipv6 firewall address-list remove [find where list="CBNNET6"]
/ipv6 firewall address-list set [find where list="CBNNET6_tmp"] list="CBNNET6"
}
