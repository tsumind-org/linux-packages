// Trang https://pkg.tsumind.com/security (phieu SEC2). Du lieu lay luc build tu worker/security/trust.json:
// chi so do THAT kem lien ket trang ket qua cua ben thu ba + ngay do; khong goi API ngoai khi nguoi xem mo trang.

import trust from '../security/trust.json' with { type: 'json' };

const TEN = {
  E1: 'OpenSSF Best Practices',
  E2: 'OpenSSF Scorecard',
  E3: 'Chữ ký kho APT/RPM (OpenPGP)',
  E4: 'security.txt (RFC 9116)',
  E5: 'Qualys SSL Labs',
  E6: 'Mozilla HTTP Observatory',
  E7: 'HSTS preload',
  E8: 'SignPath Foundation (ký mã Windows)',
  E9: 'Tín nhiệm mạng / Thông báo Bộ Công Thương',
  E10: 'SECURITY.md + báo lỗ hổng riêng trên GitHub',
  AV1: 'VirusTotal (tên miền)',
  AV2: 'Google Safe Browsing',
};

const NGAY = /^\d{4}-\d{2}-\d{2}$/;

/** Kiem khuon trust.json; nem loi neu sai (test chay ham nay de chan du lieu hong truoc khi trien khai). */
export function kiemTrust(t = trust) {
  const loi = [];
  if (!Array.isArray(t.evidence) || !t.evidence.length) loi.push('evidence rong');
  for (const e of t.evidence || []) {
    if (!TEN[e.id]) loi.push(`id la: ${e.id}`);
    if (!e.status) loi.push(`${e.id}: thieu status`);
    if (!/^https:\/\//.test(e.url || '')) loi.push(`${e.id}: url phai la https`);
    if (!NGAY.test(e.measured || '')) loi.push(`${e.id}: measured phai la YYYY-MM-DD`);
  }
  for (const m of t.missing || []) {
    if (!TEN[m.id]) loi.push(`missing id la: ${m.id}`);
    if (!m.reason) loi.push(`missing ${m.id}: thieu ly do`);
  }
  if (!/^[0-9A-F]{40}$/.test(t.key?.fingerprint || '')) loi.push('key.fingerprint phai la 40 ky tu hex hoa');
  if (loi.length) throw new Error(`trust.json sai: ${loi.join('; ')}`);
  return true;
}

function nhomVanTay(fp) {
  return fp.match(/.{4}/g).join(' ');
}

/** Than trang (sau <title>), tham so esc de dung chung ham thoat cua index.js. */
export function thanTrangSecurity(esc, t = trust) {
  const dong = t.evidence.map((e) => `<tr><td>${esc(TEN[e.id])}</td><td>${esc(e.status)}</td>
<td class="ng"><a href="${esc(e.url)}" rel="noopener">Kiểm chứng ↗</a><br><span class="mut">${esc(e.measured)}</span></td></tr>`).join('\n');
  const thieu = (t.missing || []).map((m) => `<li><strong>${esc(TEN[m.id])}</strong>: ${esc(m.reason)}</li>`).join('\n');
  const fp = t.key.fingerprint;
  return `
<style>td,td:first-child{white-space:normal;word-break:normal;vertical-align:top}td.ng{white-space:nowrap}.cuon{overflow-x:auto}
pre{overflow-x:auto;padding:.75rem;border:1px solid var(--line);border-radius:6px}pre.vt{white-space:pre-wrap}
@media (max-width:40rem){.cuon table,.cuon tr,.cuon td{display:block}.cuon th{display:none}.cuon tr{border-bottom:1px solid var(--line);padding:.5rem 0}
.cuon td{border:0;padding:.1rem 0}.cuon td:first-child{font-weight:600}.cuon td.ng br{display:none}.cuon td.ng span{margin-left:.5rem}}
h2{margin-top:2rem;font-size:1.15rem}</style>
<h1>An toàn và bảo mật - kho gói TsuMIND</h1>
<p class="mut">Mọi mục dưới đây có liên kết tới kết quả do bên thứ ba lưu trữ để bạn tự kiểm. Không có liên kết thì không ghi.</p>

<h2 id="bao-lo-hong">Báo lỗ hổng</h2>
<p>Gửi riêng qua <a href="https://github.com/tsumind-org/linux-packages/security/advisories/new">GitHub Security Advisory</a>
hoặc thư <a href="mailto:security@tsumind.com">security@tsumind.com</a>. Phản hồi trong 7 ngày. Xin đừng mở issue công khai.
Chi tiết: <a href="https://github.com/tsumind-org/linux-packages/blob/main/SECURITY.md">SECURITY.md</a> ·
<a href="/.well-known/security.txt">security.txt</a>.</p>

<h2 id="bang-chung">Bằng chứng</h2>
<div class="cuon"><table><tr><th>Bằng chứng</th><th>Kết quả</th><th>Nguồn, ngày đo</th></tr>
${dong}</table></div>

<h2 id="tu-kiem">Tự kiểm khoá ký và gói</h2>
<p>APT và DNF tự kiểm chữ ký mỗi lần cập nhật. Trước khi thêm kho, đối chiếu vân tay khoá kho với vân tay dưới đây:</p>
<pre class="vt"><code>${esc(nhomVanTay(fp))}</code></pre>
<pre><code>curl -fsSL https://pkg.tsumind.com/tsumind-archive-keyring.gpg | gpg --show-keys --with-fingerprint</code></pre>
<p>Kiểm một gói đã tải về:</p>
<pre><code># Debian, Ubuntu: apt kiểm InRelease rồi so SHA-256 của gói với chỉ mục
sudo apt update
# Fedora, RHEL, openSUSE
rpm --checksig ten-goi.rpm</code></pre>
<p>Khoá này được giữ liên tục qua lần đổi tên miền:
<a href="${esc(t.key.continuity)}">tuyên bố liên tục khoá đã ký</a>.</p>

<h2 id="chua-co">Chưa có hoặc không áp dụng</h2>
<ul>
${thieu}
</ul>
<p class="mut"><a href="/">Trang kho gói</a> · <a href="https://tsumind.com/security">tsumind.com/security</a> (toàn hệ)</p>`;
}
