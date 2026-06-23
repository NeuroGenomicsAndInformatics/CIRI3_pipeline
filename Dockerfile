##########################################
FROM continuumio/miniconda3:main

ARG SAM_VER=1.15.1

RUN apt-get update && \
 	apt-get upgrade -y && \
	apt-get install -y --no-install-recommends \
  build-essential \
  git \
  wget \
  libz-dev \
  libbz2-dev \
  rsync \
  openjdk-17-jdk \
  zlib1g \
  zlib1g-dev \
  liblzma-dev \
  libncurses5-dev \
  libncursesw5-dev \
  software-properties-common && \
  apt-get -y clean && \
  apt-get -y autoclean && \
  apt-get -y autoremove

RUN git clone https://github.com/gyjames/CIRI3.git && \
	cd CIRI3 && \
	conda env create -n CIRI3 -f ./environment.yaml

RUN wget -q -P /tmp https://github.com/samtools/samtools/releases/download/${SAM_VER}/samtools-${SAM_VER}.tar.bz2 \
  && tar xjvf /tmp/samtools-${SAM_VER}.tar.bz2 -C /tmp \
  && cd /tmp/samtools-${SAM_VER}/ \
  && ./configure \
  && make \
  && cp /tmp/samtools-${SAM_VER}/samtools /usr/local/bin
  
RUN git clone --recursive https://github.com/bwa-mem2/bwa-mem2.git \
  && cd bwa-mem2 \
  && make \
  && cp bwa-mem2* /usr/local/bin

COPY ./scripts/* /scripts/

CMD ["/bin/bash"]
