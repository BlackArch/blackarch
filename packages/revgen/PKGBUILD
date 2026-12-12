# Maintainer: Rickert155 <maksim@webcadev.ru>
pkgname=revgen
pkgver=1.0.0
pkgrel=1
pkgdesc="Reverse Shell Generator"
arch=('x86_64')
url="https://github.com/Rickert155/RevGen"
license=('WTFPL')
depends=('python')
makedepends=('git')
source=("git+https://github.com/Rickert155/RevGen.git")
sha256sums=('SKIP')

prepare() {
    cd "$srcdir/RevGen"
    chmod +x revgen.py
}

build() {
    cd "$srcdir/RevGen"
    python -m py_compile revgen.py
}

package() {
    cd "$srcdir/RevGen"

    install -Dm755 revgen.py "$pkgdir/usr/bin/revgen"

    install -Dm644 LICENSE "$pkgdir/usr/share/licenses/$pkgname/LICENSE"

    install -Dm644 README.md "$pkgdir/usr/share/doc/$pkgname/README.md"
}

