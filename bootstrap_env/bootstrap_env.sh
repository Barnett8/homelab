#!/bin/bash
./bootstrap_apt.sh
./bootstrap_vim.sh
pushd bootstrap_pi
	./bootstrap_pi.sh
popd
