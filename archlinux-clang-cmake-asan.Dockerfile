FROM archlinux:latest

# Prepare build environment
RUN pacman -Sy --noconfirm clang \
	&& pacman -Sy --noconfirm wget \
	&& pacman -Sy --noconfirm git \
	&& pacman -Sy --noconfirm openssl

RUN echo "*** Getting CMake ***" \
	&& pacman -Sy --noconfirm cmake make

ARG hgrev=HEAD

RUN echo "*** Downloading SObjectizer ***" \
	&& cd /tmp \
	&& git clone https://github.com/stiffstream/sobjectizer \
	&& cd sobjectizer \
	&& git checkout $hgrev

RUN echo "*** Building SObjectizer ***" \
	&& cd /tmp/sobjectizer/dev \
	&& mkdir cmake_build \
	&& cd cmake_build \
	&& cmake -DCMAKE_INSTALL_PREFIX=target \
		-DBUILD_ALL=ON \
		-DSOBJECTIZER_SANITIZE=address \
		-DCMAKE_BUILD_TYPE=RelWithDebInfo .. \
	&& cmake --build . --parallel 8 \
	&& cmake --build . --target test

