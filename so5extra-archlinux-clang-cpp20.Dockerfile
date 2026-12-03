FROM archlinux:latest

# Prepare build environment
RUN pacman -Sy --noconfirm clang \
	&& pacman -Sy --noconfirm wget \
	&& pacman -Sy --noconfirm git \
	&& pacman -Sy --noconfirm openssl

RUN echo "*** Getting CMake ***" \
	&& pacman -Sy --noconfirm cmake make

ARG hgrev=HEAD

RUN echo "*** Downloading so5extra ***" \
	&& cd /tmp \
	&& git clone https://github.com/stiffstream/so5extra \
	&& cd so5extra \
	&& git checkout $hgrev

RUN echo "*** Building so5extra ***" \
	&& cd /tmp/so5extra/dev \
	&& mkdir cmake_build \
	&& cd cmake_build \
	&& cmake -DCMAKE_INSTALL_PREFIX=target \
		-DCMAKE_BUILD_TYPE=Release .. \
		-DCMAKE_CXX_COMPILER=clang++ \
	&& cmake --build . --config Release --parallel 8 \
	&& cmake --build . --target test \
	&& cmake --build . --target install

