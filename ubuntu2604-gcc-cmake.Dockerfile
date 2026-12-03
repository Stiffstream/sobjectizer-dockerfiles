FROM ubuntu:26.04

# Prepare build environment
RUN apt-get update && \
    apt-get -qq -y install gcc g++ cmake \
	 git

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
		-DCMAKE_BUILD_TYPE=Release .. \
	&& cmake --build . --config Release --parallel 8 \
	&& cmake --build . --target test \
	&& cmake --build . --target install

