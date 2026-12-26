# Mikrotik-CIDR

MikroTik RouterOS v7 firewall address-lists for China and major Chinese ISPs,
regenerated daily by GitHub Actions (03:00 UTC).

## Lists

| File | Address-list | Content |
| --- | --- | --- |
| `data/cn.rsc` | `CN` | China IPv4 |
| `data/cn6.rsc` | `CN6` | China IPv6 |
| `data/telecom.rsc` / `telecom6.rsc` | `China_Telecom` / `China_Telecom6` | China Telecom |
| `data/unicom.rsc` / `unicom6.rsc` | `China_Unicom` / `China_Unicom6` | China Unicom |
| `data/cmcc.rsc` / `cmcc6.rsc` | `China_Mobile` / `China_Mobile6` | China Mobile |
| `data/cernet.rsc` / `cernet6.rsc` | `CERNET` / `CERNET6` | CERNET |
| `data/cstnet.rsc` / `cstnet6.rsc` | `CSTNET` / `CSTNET6` | CSTNET |
| `data/cbnnet.rsc` / `cbnnet6.rsc` | `CBNNET` / `CBNNET6` | China Broadcasting Network |

## Import

Each `.rsc` imports atomically: entries go into a `<name>_tmp` list first,
the count is verified, and only then is the old list replaced. If the import
is interrupted, the old list stays intact.

```routeros
/tool fetch url="https://raw.githubusercontent.com/Mikesuu/Mikrotik-CIDR/main/data/cn.rsc" mode=https check-certificate=yes dst-path=cn.rsc
/import file-name=cn.rsc
```
## Data sources

- [gaoyifan/china-operator-ip](https://github.com/gaoyifan/china-operator-ip)
- [misakaio/chnroutes2](https://github.com/misakaio/chnroutes2)
- [ipverse/as-ip-blocks](https://github.com/ipverse/as-ip-blocks) (extra CN ASNs and CBNNET)

Private, reserved, documentation and multicast ranges are filtered out;
overlapping networks are collapsed. Generation fails instead of committing
when a list is too small, changes by more than 30% versus the previous
version, or too many optional source downloads fail.
