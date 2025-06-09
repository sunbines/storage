#
# **************************************************************
# *                                                            *
# * Author: sunbin (2024)                                      *
# * URL: https://ftp.gnu.org/pub/gnu/global/				   *
# *                                                            *
# * Copyright notice:                                          *
# * Free use of this C++ Makefile template is permitted under  *
# * the guidelines and in accordance with the the MIT License  *
# * http://www.opensource.org/licenses/MIT                     *
# *                                                            *
# **************************************************************
# 

# https://gitee.com/src-openeuler/cmake
TOPDIR := $(shell /bin/pwd)
core_src_dir = $(TOPDIR)
build_dir = $(TOPDIR)/build
cmake_src_dir = $(core_src_dir)/cmake-3.22.0
cmake_dest_dir = $(build_dir)/SOURCES/cmake-3.22.0
config_src_dir = $(TOPDIR)/config
cmake = cmake-3.22.0

build_cmake:
	@(if [ -d $(build_dir) ]; then rm -rf $(build_dir); fi)
	@(mkdir -p $(build_dir)/{BUILD,BUILDROOT,RPMS,SOURCES,SPECS,SRPMS})
	@(if [ -d $(cmake_dest_dir) ]; then mkdir -p $(cmake_dest_dir); fi)

	@echo "---------- copy cmake files ----------"
	@cp -a $(cmake_src_dir) $(cmake_dest_dir)
	@(cd $(build_dir)/SOURCES; tar zcvf $(cmake).tar.gz $(cmake); rm -rf $(cmake))
	@(cp -af config/*  $(build_dir)/SOURCES)

	@echo "---------- copy spec ----------"
	@(cp -af $(core_src_dir)/cmake.spec $(build_dir)/SPECS)

	@echo "---------- build cmake ----------"
	@(rpmbuild -ba --define="_topdir $(build_dir)" $(build_dir)/SPECS/cmake.spec)

install:
	@(cd $(build_dir)/RPMS/x86_64; rpm -vih *.x86_64.rpm --force)
clean:
	-rm -rf $(build_dir)
