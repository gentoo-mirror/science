# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=meson-python
PYTHON_COMPAT=( python3_{13..15} )
DISTUTILS_EXT=1

inherit fortran-2 distutils-r1 flag-o-matic pypi

DESCRIPTION="Miscellaneous tools for scientific computing"
HOMEPAGE="https://github.com/has2k1/scikit-misc"

LICENSE="BSD"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="
	dev-python/numpy:=[${PYTHON_USEDEP}]
"
RDEPEND="${DEPEND}"
BDEPEND="
	dev-python/cython[${PYTHON_USEDEP}]
"

EPYTEST_PLUGINS=()
distutils_enable_tests pytest

python_configure_all() {
	# LOESS has mismatched C and Fortran declarations in 0.5.3
	# LTO compilation fails with -Werror=lto-type-mismatch
	# https://github.com/has2k1/scikit-misc/pull/47
	filter-lto
}

python_test() {
	cd "${T}" || die
	epytest --pyargs skmisc
}
