# Maintainer: Felipe Ruhland <dev@feliperuhland.com>
pkgname=lumo-bin
pkgver=0.5.10
pkgrel=1
pkgdesc="Lumo: Proton's private AI assistant (official desktop client)"
arch=('x86_64')
url="https://proton.me/lumo"
license=('LicenseRef-Proprietary')
depends=('webkit2gtk-4.1' 'gtk3' 'libayatana-appindicator')
optdepends=('gnome-keyring: secure credential storage'
            'kwallet: secure credential storage (KDE)')
provides=('lumo')
conflicts=('lumo')
options=('!strip')
source=("https://proton.me/download/lumo/linux/${pkgver}/Lumo_${pkgver}_amd64.deb")
sha256sums=('eae61511dc298a2d9ceb3611179a3795496a62d6a97b5870a31d695011606262')

package() {
  bsdtar -C "${srcdir}" -xf "${srcdir}/Lumo_${pkgver}_amd64.deb" data.tar.gz
  bsdtar -C "${pkgdir}" -xf "${srcdir}/data.tar.gz"
}
