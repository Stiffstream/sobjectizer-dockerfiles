FROM ubuntu:26.04

# Prepare build environment
RUN apt-get update && \
    apt-get -qq -y install gcc g++ cmake \
	 git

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
	&& cmake --build . --config Release --parallel 8 \
	&& cmake --build . --target test \
	&& cmake --build . --target install

