# Copyright 1999-2024 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{12..15} pypy3_11 pypy3_12 )

inherit pypi distutils-r1

DESCRIPTION="parser used by dev-python/pint"
HOMEPAGE="
	https://pypi.org/project/flexparser/
	https://github.com/hgrecco/flexparser
"

LICENSE="BSD"
SLOT="0"
KEYWORDS="~amd64 ~arm ~arm64 ~x86"

RDEPEND="
	$(python_gen_cond_dep '
		dev-python/typing-extensions[${PYTHON_USEDEP}]
	' 3.10 pypy3 pypy3_11)
"

distutils_enable_tests pytest
