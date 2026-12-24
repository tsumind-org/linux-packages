#!/usr/bin/env bash
# Cai THAT moi goi trong kho bang dung lenh in tren website, kiem roi go sach (PACKAGING.md muc 7, 9).
#   kiem-cai.sh apt|rpm <goc-kho> [goi...]      vd: kiem-cai.sh apt https://pkg.tsumind.com lotus-share
#   Khong ghi goi -> cai moi goi liet ke o <goc-kho>/packages.txt.
#   Sau do kiem duong chuyen ten (<goc-kho>/chuyen-tiep.txt, dong "<ten cu> <ten moi>"): cai ten cu -> ra goi moi.
#   NANG_CAP_TU=<kho khac> (vd https://pkg.tsumind.com): cai ten cu TU KHO DO truoc, roi `apt upgrade` / `dnf upgrade`
#   tu <goc-kho> phai tu chuyen sang goi moi va go sach /opt/<ten cu>.
# Chay voi quyen root trong container sach (ubuntu/debian/fedora).
set -euo pipefail
kind=$1; base=$2; shift 2
pkgs=("$@")

# Kho dang phat hanh co the con theo ten tep cu (TMNC-EXCEPTION: truoc lan xuat ban dau tien sau khi doi ten).
ten_kho() { curl -fsI "$1/tsumind-archive-keyring.gpg" >/dev/null 2>&1 && echo tsumind || echo tsudev; }  # TMNC-EXCEPTION: kho goc cu (NANG_CAP_TU)

# Loi da biet cua goi DONG BANG (products.json dongBang, ADR-0009): khong duoc phat hanh ban sua. Dang "<goi>:<thu vien>".
#   tsudev-files 2.4.x khong khai bao libxkbcommon; Fedora 45 khong con keo theo. May co giao dien do hoa thuong da co san.  # TMNC-EXCEPTION: ten goi da phat hanh
THIEU_DA_BIET="tsudev-files:libxkbcommon.so.0"  # TMNC-EXCEPTION: ten goi da phat hanh

kiem_goi() {
  local p=$1 exe lib
  [ -x "/usr/bin/$p" ] || { echo "LOI: thieu /usr/bin/$p"; exit 1; }
  exe=$(readlink -f "/usr/bin/$p")
  echo "== $p -> $exe"
  # Moi thu vien goi mang theo phai phan giai duoc, tru thu vien chi nap TUY CHON:
  #   libdartjni.so - chi nap khi chay tren Android/JVM;
  #   libcoreclrtraceptprovider.so - plugin LTTng cua .NET, coreclr dlopen va bo qua neu thieu liblttng-ust.
  # Kiem HET roi moi dung: bao du danh sach thu vien thieu (de repo san pham sua phu thuoc mot lan).
  local thieu=""
  for lib in "$exe" $(find "$(dirname "$exe")" -name '*.so' ! -name 'libdartjni.so' ! -name 'libcoreclrtraceptprovider.so'); do
    local so
    for so in $(LD_LIBRARY_PATH="$(dirname "$exe")/lib" ldd "$lib" | awk '/not found/{print $1}'); do
      if [[ " $THIEU_DA_BIET " == *" $p:$so "* ]]; then
        echo "CANH BAO: $lib thieu $so (goi dong bang, khong sua duoc - xem THIEU_DA_BIET)"
      else
        echo "LOI: $lib thieu $so"; thieu+=" $so"
      fi
    done
  done
  if [ -n "$thieu" ]; then
    echo "LOI: $p thieu thu vien he thong (khai bao vao linux.deb/rpm.depends):$(tr ' ' '\n' <<<"$thieu" | sort -u | tr '\n' ' ')"
    exit 1
  fi
  [ -f "/usr/share/applications/$p.desktop" ] || { echo "LOI: thieu .desktop"; exit 1; }
}

kiem_chuyen() {  # <ten cu> <ten moi>: goi moi da cai + chay duoc, tep cua goi cu da go
  kiem_goi "$2"
  [ ! -e "/opt/$1" ] || { echo "LOI: con /opt/$1 sau khi chuyen sang $2"; exit 1; }
  [ ! -e "/usr/bin/$1" ] || { echo "LOI: con /usr/bin/$1 sau khi chuyen sang $2"; exit 1; }
}

if [ "$kind" = apt ]; then
  export DEBIAN_FRONTEND=noninteractive
  apt-get update -qq && apt-get install -y -qq curl ca-certificates >/dev/null
  them_kho() {
    # --- lenh tren website (chi doi goc kho khi chay thu cuc bo) ---
    local t; t=$(ten_kho "$1"); rm -f /etc/apt/sources.list.d/tsu{mind,dev}.list
    curl -fsSL "$1/$t-archive-keyring.gpg" | tee "/usr/share/keyrings/$t.gpg" >/dev/null
    echo "deb [signed-by=/usr/share/keyrings/$t.gpg] $1/apt stable main" | tee "/etc/apt/sources.list.d/$t.list"
    apt-get update 2>&1 | tee /tmp/apt-update.log
    if grep -E '^(W|E):' /tmp/apt-update.log; then echo "LOI: apt update canh bao/loi (chu ky?)"; exit 1; fi
  }
  [ ${#pkgs[@]} -gt 0 ] || mapfile -t pkgs < <(curl -fsSL "$base/packages.txt")
  mapfile -t chuyen < <(curl -fsSL "$base/chuyen-tiep.txt" 2>/dev/null || true)
  if [ -n "${NANG_CAP_TU:-}" ] && [ ${#chuyen[@]} -gt 0 ]; then
    them_kho "$NANG_CAP_TU"
    for d in "${chuyen[@]}"; do
      read -r cu moi <<<"$d"; apt-get install -y "$cu"
      # Sau khi kho da xuat ban ban chuyen tiep, nguon khong con ban cu that: van kiem duoc ket qua cuoi.
      if dpkg -s "$moi" >/dev/null 2>&1; then echo "CANH BAO: $NANG_CAP_TU khong con $cu ban cu - chi kiem trang thai cuoi"; fi
    done
  fi
  them_kho "$base"
  for p in "${pkgs[@]}"; do
    [ -z "${NANG_CAP_TU:-}" ] || break  # che do nang cap: chi kiem duong chuyen (lan chay thuong da kiem goi)
    apt-get install -y "$p"
    kiem_goi "$p"
    apt-get remove -y --purge "$p"
    [ ! -e "/opt/$p" ] || { echo "LOI: go khong sach /opt/$p"; exit 1; }
  done
  if [ ${#chuyen[@]} -gt 0 ]; then
    if [ -n "${NANG_CAP_TU:-}" ]; then
      apt -y upgrade  # dung lenh nguoi dung go; `apt upgrade` duoc cai goi moi (goi chuyen tiep phu thuoc)
    else
      for d in "${chuyen[@]}"; do read -r cu moi <<<"$d"; apt-get install -y "$cu"; done
    fi
    for d in "${chuyen[@]}"; do
      read -r cu moi <<<"$d"
      kiem_chuyen "$cu" "$moi"
      apt-get remove -y --purge "$cu" "$moi"
      [ ! -e "/opt/$moi" ] || { echo "LOI: go khong sach /opt/$moi"; exit 1; }
    done
  fi
else
  dnf install -y -q curl findutils >/dev/null
  them_kho() {
    # --- lenh tren website (gpgcheck=1 + repo_gpgcheck=1: dnf tu choi goi/sieu du lieu khong ky dung khoa) ---
    local t; t=$(ten_kho "$1"); rm -f /etc/yum.repos.d/tsu{mind,dev}.repo
    curl -fsSLo "/etc/yum.repos.d/$t.repo" "$1/rpm/$t.repo"
    sed -i -E "s#https://pkg\.tsu(mind|dev)\.com#$1#g" "/etc/yum.repos.d/$t.repo"
    # Cung ma kho khi doi goc kho: bo sieu du lieu dem, khong thi dnf dung lai kho truoc.
    dnf clean all && dnf makecache --refresh
  }
  [ ${#pkgs[@]} -gt 0 ] || mapfile -t pkgs < <(curl -fsSL "$base/packages.txt")
  mapfile -t chuyen < <(curl -fsSL "$base/chuyen-tiep.txt" 2>/dev/null || true)
  if [ -n "${NANG_CAP_TU:-}" ] && [ ${#chuyen[@]} -gt 0 ]; then
    them_kho "$NANG_CAP_TU"
    for d in "${chuyen[@]}"; do
      read -r cu moi <<<"$d"; dnf install -y "$cu"
      rpm -q "$cu" >/dev/null || echo "CANH BAO: $NANG_CAP_TU khong con $cu ban cu - chi kiem trang thai cuoi"
    done
  fi
  them_kho "$base"
  for p in "${pkgs[@]}"; do
    [ -z "${NANG_CAP_TU:-}" ] || break  # cai goi moi o day se Obsoletes luon ten cu truoc buoc `dnf upgrade`
    dnf install -y "$p"
    kiem_goi "$p"
    dnf remove -y "$p"
    [ ! -e "/opt/$p" ] || { echo "LOI: go khong sach /opt/$p"; exit 1; }
  done
  if [ ${#chuyen[@]} -gt 0 ]; then
    if [ -n "${NANG_CAP_TU:-}" ]; then
      dnf upgrade -y  # Obsoletes trong goi moi -> dnf tu thay goi cu
    else
      for d in "${chuyen[@]}"; do read -r cu moi <<<"$d"; dnf install -y "$cu"; done  # Provides ten cu
    fi
    for d in "${chuyen[@]}"; do
      read -r cu moi <<<"$d"
      kiem_chuyen "$cu" "$moi"
      dnf remove -y "$moi"
      [ ! -e "/opt/$moi" ] || { echo "LOI: go khong sach /opt/$moi"; exit 1; }
    done
  fi
fi
[ ${#pkgs[@]} -gt 0 ] || { echo "LOI: khong co goi nao de kiem"; exit 1; }
echo "DAT: ${pkgs[*]} ($kind, $base)"
